-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78161960, "Reject Reborn", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares a direct attack: End the Battle Phase, then you can Special Summon 1 Tuner and 1 Synchro Monster from your Graveyard, but they have their effects negated.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", isSynchro = true, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
