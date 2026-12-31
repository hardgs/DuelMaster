-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99185129, "Nekroz of Clausolas", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned. You can only use each of these effects of \"Nekroz of Clausolas\" once per turn.\n\u{25cf} You can discard this card; add 1 \"Nekroz\" Spell/Trap from your Deck to your hand.\n\u{25cf} (Quick Effect): You can target 1 face-up monst",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "nekroz" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
