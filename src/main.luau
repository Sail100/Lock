local cloneref = cloneref or function(serv) return serv end
local clonefunction = clonefunction or function(func) return func end

local httpservice = cloneref(game:GetService('HttpService'));
local players = cloneref(game:GetService('Players'));

local request = clonefunction(http_request or http.request or request)
local lplr = players.LocalPlayer;

if not isfolder('lock') then
	makefolder('lock')
end

local api = require('@games/main');
local data = {
	{
		Name = 'Arsenal',
		Games = { 286090429 },
		Loader = require('@games/Arsenal/Load')
	}
}

for i, v in data do
	if v.Games then
		for k, v2 in v.Games do
			if game.PlaceId == v2 then
				v.Loader(api);
				return
			end
		end
	end
end