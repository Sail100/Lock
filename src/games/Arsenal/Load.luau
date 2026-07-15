local addconnection = function(t, conn) 
    table.insert(t, conn)
end

local clearconn = function(t)
    for _, v in t do
        v:Disconnect()
    end

    table.clear(t)
end

return function(api)
    local library = require('@src/utils/ui.luau')
    local ui = library.init('Lock', '1.0.0', 'LOCK_LIBRARY')

    local tabs = {
        Combat = {
            Tab = nil,
            Connections = {},
        },

        Legit = {
            Tab = nil,
            Connections = {}
        },

        Renderer = {
            Tab = nil,
            Connections = {}
        },

        World = {
            Tab = nil,
            Connections = {}
        }
    }

    for i, v in tabs do
        tabs[i].Tab = ui:AddTab(i)
    end

    do
        local tab = tabs.Renderer.Tab
        local visual = tab:AddSeperator('Visual')

        local chams, team, enemy
        local teammates = {}
        local enemies = {}

        chams = visual:AddToggle({
            title = 'Chams',
            desc = 'Gives everyone highlights.',
            callback = function(callback)
                if callback then
                    table.clear(teammates)
                    table.clear(enemies)

                    local teamcolor = api.player.Character:GetAttribute('TeamColor');

                    for i, v in api.players:GetPlayers() do
                        if v == api.player then continue end;
                        if not v.Character then
                            continue
                        end

                        if v.Character:GetAttribute("TeamColor") == teamcolor then
                            table.insert(teammates, v);
                        else
                            table.insert(enemies, v)
                        end
                    end;

                    if team.getToggled() then
                        for i, v in teammates do
                            if not v or not v.Character or not v.Character:FindFirstChild('Humanoid') then continue end;

                            local highlight = v.Character:FindFirstChild('Locker-TCham')

                            if not highlight then
                                highlight = Instance.new('Highlight')
                                highlight.Name = 'Locker-TCham'
                                highlight.Parent = v.Character
                            end

                            highlight.FillColor = team.colorpicker.getColor()
                            highlight.OutlineColor = team.colorpicker.getColor()
                        end

                        for i, v in enemies do
                            if not v or not v.Character or not v.Character:FindFirstChild('Humanoid') then continue end;

                            local highlight = v.Character:FindFirstChild('Locker-ECham')

                            if not highlight then
                                highlight = Instance.new('Highlight')
                                highlight.Name = 'Locker-ECham'
                                highlight.Parent = v.Character
                            end
                            
                            highlight.FillColor = enemy.colorpicker.getColor()
                            highlight.OutlineColor = enemy.colorpicker.getColor()
                        end

                        --to do connections
                    end
                end
            end
        })

        team = visual:AddToggle({
            title = 'Team',
            colorpicker = {
                default = Color3.fromRGB(112, 198, 224)
            }
        })

        enemy = visual:AddToggle({
            title = 'Enemy',
            colorpicker = {
                default = Color3.fromRGB(202, 107, 107)
            }
        })
    end
end