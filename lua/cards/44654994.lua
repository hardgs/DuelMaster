-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44654994, "Artmage Impasto -Recapture-", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control an \"Artmage\" monster, you can activate this card the turn it was Set. When your opponent activates a monster effect: You can banish 1 Fusion Monster you control (until the End Phase), and if you do, negate the activation, and if you do that, destroy that monster, then if you have 3 or",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "artmage" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "spelltrap", filter = { kind = "spelltrap" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
