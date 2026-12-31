-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(25415161, "Springans Interluder", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a card or effect: You can return 1 \"Springans\" Xyz Monster you control to the Extra Deck, then apply 1 of these effects.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Negate that activated effect.", "Special Summon 1 Level 8 monster from your GY. If a face-up Xyz Monster you cont" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -1000, dur = "end_turn" })
      end
    end,
  }
end)
