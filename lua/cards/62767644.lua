-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(62767644, "Inferno of the Ashened", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can place 1 \"Obsidim, the Ashened City\" from your Deck, face-up in either Field Zone. You can target 1 face-up card your opponent controls and 1 Level 8 or higher DARK Pyro monster in your GY; send that card on the field to the GY, and if you do, Special Summon that ",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { race = "Pyro", attribute = "DARK", kind = "monster", levelMin = 8, faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      local pick = kit.pick(g, { t = "search", who = "me", where = "grave", filter = { kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } }, "Choose a monster to Special Summon")
      for i, h in ipairs(pick) do
        if g:freeMonsterZones(g.opponent) > 0 then g:specialSummon(h, { player = g.opponent, position = "defense" }) end
      end
    end,
  }
end)
