-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13685271, "Treaty on Uniform Nomenclature", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "activated",
    description = "If you control 2 or more face-up monsters with the same name, except Tokens: Apply this effect, depending on how many you control.\n\u{25cf} Exactly 2: Destroy 1 Spell/Trap Card your opponent controls.\n\u{25cf} Exactly 3: Destroy all Spell/Trap Cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
