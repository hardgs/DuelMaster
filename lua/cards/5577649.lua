-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5577649, "Scrap Crash", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a \"Scrap\" monster you control is destroyed and sent to the Graveyard. Destroy all face-up Spell/Trap Cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
