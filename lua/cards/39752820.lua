-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39752820, "Lib the World Key Blademaster", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Can only be Link Summoned while you have a \"World Legacy\" card in your GY. You can only use each of the following effects of \"Lib the World Key Blademaster\" once per turn.\n\u{25cf} During your Main Phase: You can Set 1 \"World Legacy\" Spell/Trap directly from your Deck, but it cannot be activated this turn ",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "world legacy" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
