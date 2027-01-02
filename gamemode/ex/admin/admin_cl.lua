local function Open_Admin_xRust(ply, cmd, tbl)
    if not ply:IsAdmin() then return end
    local scrW, scrH = ScrW() / 2, ScrH() / 2
    local xAdmin = vgui.Create("DFrame")
    xAdmin:SetTitle("xRust-Admin")
    xAdmin:SetSize(scrW, scrH)
    xAdmin:Center()
    xAdmin:MakePopup()
    local xAdmin_LEFT = xAdmin:Add("gRust.ControlPanel")
    xAdmin_LEFT:SetTitle("Admin")
    xAdmin_LEFT:Dock(FILL)
    xAdmin_LEFT:DockMargin(0, 0, scrW - 150, 0)
    local xAdmin_Right = xAdmin:Add("gRust.ControlPanel")
    xAdmin_Right:SetTitle("Root")
    xAdmin_Right:Dock(FILL)
    xAdmin_Right:DockMargin(145, 0, 0, 0)
    local btn = {}
    local function LoadPanel(id)
        for k, v in pairs(btn) do
            if not IsValid(v) then continue end
            v:Remove()
            btn[k] = nil
        end

        for k, v in pairs(gRust.Why.Because.Admin) do
            local xAdmin_LEFT_Button = xAdmin_Right:Add("gRust.Button")
            xAdmin_LEFT_Button:Dock(TOP)
            xAdmin_LEFT_Button:DockMargin(0, 0, 0, 0)
            xAdmin_LEFT_Button:SetText(k .. " - " .. tostring(id:Nick()))
            xAdmin_LEFT_Button.DoClick = function(self)
                net.Start("xadmin_sendmsg")
                net.WriteEntity(id)
                net.SendToServer()
                if k == "Kick" then
                    id.xAdmin_LEFT_Button:Remove()
                    for k, v in pairs(btn) do
                        if not IsValid(v) then continue end
                        v:Remove()
                        btn[k] = nil
                    end
                end
            end

            table.insert(btn, xAdmin_LEFT_Button)
        end
    end

    for k, v in pairs(player.GetAll()) do
        v.xAdmin_LEFT_Button = xAdmin_LEFT:Add("gRust.Button")
        v.xAdmin_LEFT_Button:Dock(TOP)
        v.xAdmin_LEFT_Button:DockMargin(0, 0, 0, 0)
        v.xAdmin_LEFT_Button:SetText(v:Nick())
        v.xAdmin_LEFT_Button.DoClick = function(self) LoadPanel(v) end
    end
end

concommand.Add("xrust_admin", function(ply, cmd, args) Open_Admin_xRust(ply, cmd, args) end)