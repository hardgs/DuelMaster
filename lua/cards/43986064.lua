-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43986064, "Giant Starfall", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can activate the effects of monsters without a Level in response to this card's activation. Target 1 face-up monster without a Level on the field; for the rest of this turn, any battle damage from battles involving that target is halved, it cannot activate its effects or be destroyed ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
