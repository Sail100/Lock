--!nocheck
--!nolint

--[[
    @project: Lock
    @author: @xzxkw

    The ultimate script.
]]

local a={cache={}}do do local b=function()local b={}b.ok=print return b end function a.a()local c=a.cache.a if not c then c={c=b()}a.cache.a=c end return c.c end end do local b=function()return function(b)print'aa'end end function a.b()local c=a.cache.b if not c then c={c=b()}a.cache.b=c end return c.c end end end if getgenv().executed then return end getgenv().executed=true local b,c=cloneref or function(b)return b end,clonefunction or function(b)return b end local d,e,f=b(game:GetService'HttpService'),b(game:GetService'Players'),c(http_request or http.request or request)local g=e.LocalPlayer if not f then g:Kick(`The executor ${identityexecutor()or'None'} is not supported with Lock.`)return end if not isfolder'lock'then makefolder'lock'end local h,i=a.a(),{{Name='Arsenal',Games={286090429},Loader=a.b()}}for j,k in i do if k.Games then for l,m in k.Games do if game.PlaceId==m then k.Load(h)return end end end end