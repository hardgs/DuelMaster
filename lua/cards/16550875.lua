-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16550875, "Inzektor Sword - Zektkaliber", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to an \"Inzektor\" monster. It gains 800 ATK and DEF.",
    stat = { atk = 800, def = 800 },
    appliesTo = function(g, t) return g:flag(g.card, "equip") == t.uid end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this face-up card on the field is sent to the Graveyard: Target 1 \"Inzektor\" monster in your Graveyard; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "inzektor" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
