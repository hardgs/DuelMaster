-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(43405287, "D - Chain", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target a \"Destiny HERO\" monster you control; equip this card to that target. It gains 500 ATK. When it destroys a monster your opponent controls by battle and sends it to the Graveyard: Inflict 500 damage to your opponent.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "destiny hero" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
