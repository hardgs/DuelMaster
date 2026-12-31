-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11845050, "Right-Hand Shark", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can add 1 \"Left-Hand Shark\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "left-hand shark" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY and you control no monsters: You can Special Summon this card, but banish it when it leaves the field.",
    condition = function(g) return #g:monsters(g.player) == 0 and g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "This card cannot be destroyed by battle." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      end
    end,
  }
end)
