print("[Admin] Why Becuse Admin Loaded")
gRust.Why = {
    Because = {
        Admin = {
            Kick = {
                Name = function() return "Kick" end,
                func = function(adm, pl)
                    pl:Kick("Not following rules!")
                    print(Format("%s Kicked %s Becuse:: %s", adm:Nick(), pl:Nick(), "Not following rules!"))
                end,
            }
        },
    },
}
--gRust.Why.Because.Admin.Kick["func"](=admin"admin",=playertokick"player",=reason"test")