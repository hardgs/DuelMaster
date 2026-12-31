-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27104921, "Forge a New Future", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per Chain, if a Link-4 monster is Link Summoned: You can place 1 counter on this card (max. 3), then you can apply the following effect based on the number of counters on it.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "1: Declare 1 card name, and if you do, the activated effects and effects on the ", "2: Special Summon 1 Level 4 or lower monster from your GY.", "3: Send this card to the GY, and if you do, Special Summon 1 Link-4 monster from" }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
      if opt == 3 then
        kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
