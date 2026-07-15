--!nocheck

local fs = require('@lune/fs')
local io = require('@lune/stdio')
local process = require('@lune/process')
local serde = require('@lune/serde')

local months = {'January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'}

local config = serde.decode('json', fs.readFile(process.args[1]));
local configs = config.configs;

local buildconfig
local watermark
local build

local replacements = {
	['--end'] = function()
		return build or '--> [compiler] source code was not found.'
	end,
	['(data.generated_date)'] = function()
		local t = os.time()

		local dt = os.date('!*t', t - (5 * 3600))
		local month = months[dt.month] or tostring(dt.month)

		dt.hour = (dt.hour - 1) % 24
		local hour12 = dt.hour % 12

		if hour12 == 0 then
			hour12 = 12
		end

		local min = string.format('%02d', dt.min)
		local formatted = `{month} {dt.day}, {dt.year} at {hour12}:{min} {(dt.hour >= 12) and 'PM' or 'AM'} CDT`
		return formatted
	end,
	['(data.config)'] = function()
		return buildconfig or ''
	end
}

local parsedconfigs = {}
for _, v in configs do table.insert(parsedconfigs, v.name) end

local defaultc

for i, v in configs do
	if v.name == (config.defaultconfig or '') then
		defaultc = i
		break
	end
end

local selected = not config.defaultconfig and io.prompt('select', 'build config', parsedconfigs) or nil
local index

if config.defaultconfig and defaultc then
	index = defaultc
else
	index = selected
end

local configoptions = configs[index]
buildconfig = configoptions.name

print(`[builder] building config: {buildconfig}`)

local darklua_res = process.exec('./dark.exe', {
	'process',
	configoptions.input,
	configoptions.output,
	'-c',
	configoptions.darkluaConfig,
})

if not darklua_res.ok then
	print(`[darklua error] {darklua_res.stderr}`)
	return
end

build = fs.readFile(configoptions.output)
watermark = configoptions.watermark and fs.readFile(configoptions.watermark) or replacements['--end']()

for marker, replacement in replacements do
	watermark = watermark:gsub(marker:gsub('([%%%+%-%*%?%[%]%^%$%(%)%%])', '%%%1'), function()
		return replacement()
	end)
end

fs.writeFile(configoptions.output, watermark)

print('build complete')
