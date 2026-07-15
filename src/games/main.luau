local api = {}

local players = cloneref(game:GetService('Players'));
local lplr = players.LocalPlayer;

api.players = players;
api.player = lplr;

return api