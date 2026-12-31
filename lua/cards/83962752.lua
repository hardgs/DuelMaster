-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83962752, "Synchro Panic", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Synchro Panic",
    operation = function(g)
      -- continuous effect card; this activation puts it on the field
    end,
  }
  c:continuous{
    range = { "spell", "field" },
    description = "Activate only if a face-up Synchro Monster(s) you control is destroyed by battle or an opponent's card effect, by targeting 1 of them; Special Summon 1 Tuner and 1 or more non-Tuners from your GY, whose total Levels equal the targeted monster's, and if you do, they cannot be destroyed by battle or c",
    props = { "indestructible_battle", "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", nonTuner = true }, t, g) end,
  }
end)
