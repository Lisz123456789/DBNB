--我有UI库了也是开源的
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Lisz123456789/DBNB/main/DBUI"))()

local iconUrl = "https://i.imgs.ovh/2026/12/06/d2d4d368f8c1a5abc49dd6787c62165a.jpg"--这里是主界面左上角的图片里面是链接我这里用的是限时的两三天以后应该就会删除如果想用的话上传GITHUB链接
local finalIcon = iconUrl
if getcustomasset and writefile and isfolder and isfile then
    pcall(function()
        if not isfolder("DBUI") then makefolder("DBUI") end
        local path = "DBUI/custom_icon.png"
        if not isfile(path) then
            writefile(path, game:HttpGet(iconUrl))
        end
        finalIcon = getcustomasset(path)
    end)
end

-- 设置左上角图片和名称 DBUI
local Window = Library:Window({
    ToggleKeybind = Enum.KeyCode.RightControl,
    Icon = finalIcon,
    Title = "DBUI"
})
--下面那些图标我用的是GITHUB上面有个人上传的 所以想用的话可以去问AI
local Aimbot = Window:Category({ Title = "自瞄", Icon = "crosshair" })
Aimbot:Toggle({ Title = "启用自瞄", Icon = "target", Default = false, Callback = function(v)
    print("自瞄", v)
    Library:Notify(v and "自瞄已开启" or "自瞄已关闭")
end })
Aimbot:Slider({ Title = "视野范围", Icon = "scan", Min = 10, Max = 500, Default = 120, Callback = function(v)
    print("视野", v)
end })
Aimbot:Dropdown({ Title = "瞄准部位", Icon = "box", Options = {"头部", "躯干", "最近"}, Default = "头部", Callback = function(v)
    print("部位", v)
    Library:Notify("瞄准部位：" .. tostring(v))
end })
Aimbot:Input({ Title = "忽略名单", Icon = "filter", Placeholder = "输入玩家名", Callback = function(v)
    print("忽略", v)
end })

local ESP = Window:Category({ Title = "透视", Icon = "eye" })
ESP:Toggle({ Title = "显示玩家", Icon = "users", Default = true, Callback = function(v)
    print("透视玩家", v)
    Library:Notify(v and "透视玩家已开启" or "透视玩家已关闭")
end })
ESP:Toggle({ Title = "显示骨骼", Icon = "bone", Default = false, Callback = function(v)
    print("骨骼", v)
    Library:Notify(v and "骨骼透视已开启" or "骨骼透视已关闭")
end })
ESP:Slider({ Title = "透视距离", Icon = "ruler", Min = 50, Max = 2000, Default = 500, Callback = function(v)
    print("距离", v)
end })

local Move = Window:Category({ Title = "移动", Icon = "move" })
Move:Toggle({ Title = "加速", Icon = "zap", Default = false, Callback = function(v)
    print("加速", v)
    Library:Notify(v and "加速已开启" or "加速已关闭")
end })
Move:Slider({ Title = "速度倍率", Icon = "gauge", Min = 1, Max = 10, Default = 2, Callback = function(v)
    print("速度", v)
end })

local Visual = Window:Category({ Title = "视觉", Icon = "palette" })
Visual:Toggle({ Title = "夜视", Icon = "moon", Default = false, Callback = function(v)
    print("夜视", v)
    Library:Notify(v and "夜视已开启" or "夜视已关闭")
end })
Visual:Slider({ Title = "亮度", Icon = "sun", Min = 0, Max = 100, Default = 50, Callback = function(v)
    print("亮度", v)
end })

local Settings = Window:Category({ Title = "设置", Icon = "settings" })
Settings:Toggle({ Title = "自动保存", Icon = "save", Default = false, Callback = function(v)
    print("保存", v)
    Library:Notify(v and "自动保存已开启" or "自动保存已关闭")
end })
Settings:Input({ Title = "配置名称", Icon = "file-text", Placeholder = "输入名称", Callback = function(v)
    print("名称", v)
end })