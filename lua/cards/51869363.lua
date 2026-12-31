-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(51869363, "Superconductive Plasma Blast", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate the following effect depending on whose turn it is; \u{25cf} Yours: Place 1 Thunder or Rock monster from your Deck on top of your Deck, then if you have a Thunder or Rock monster in your field or GY, you can destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "top" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
