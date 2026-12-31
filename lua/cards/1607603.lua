-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1607603, "Double Dai", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of these effects; \u{25cf} If you control no monsters: Special Summon 1 Level 4 Warrior monster from your Deck.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 Warrior monster you control; Special Summon 1 EARTH Warrior monster wit" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { race = "Warrior", attribute = "EARTH", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
