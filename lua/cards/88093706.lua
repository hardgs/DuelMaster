-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88093706, "Update Jammer", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per battle, during damage calculation, if your Cyberse monster battles (Quick Effect): You can activate this effect; negate all other card effects on the field until the end of the Damage Step, damage calculation for this battle uses each monster's original ATK/DEF, also if an opponent's monste",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    mandatory = true,
    description = "If this card is sent to the GY as Link Material: That Link Monster can make a second attack during each Battle Phase this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
