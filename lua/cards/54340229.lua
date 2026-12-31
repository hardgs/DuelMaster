-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54340229, "Sunavalon Bloom", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: If you control a Link-4 or higher Plant monster when this effect resolves, negate the effects of all face-up monsters your opponent currently controls. During damage calculation, if your Plant Link Monster battles: You can activate this effect; it gains ATK equal to the ",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { race = "Plant", kind = "monster", isLink = true } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "statPer", sel = { t = "self", n = { min = 1, max = 99, all = true } }, source = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" } }, key = "atk", dur = "permanent" })
    end,
  }
end)
