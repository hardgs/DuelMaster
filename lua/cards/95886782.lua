-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95886782, "ZW - Sylphid Wing", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Utopia\" monster you control; equip this card from your hand or field to it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 800 ATK.",
    stat = { atk = 800 },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a monster(s) is Special Summoned by your opponent's activated effect: You can make the equipped monster gain 1600 ATK.",
    condition = function(g) return true end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1600, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "(This ATK gain remains even if this card leaves the field or the monster becomes unaffected by card effects.) If you activate the equipped monster's effect by detaching its material, you can send this card to the GY instead of 1 of those materials.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
