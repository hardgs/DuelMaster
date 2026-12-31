-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80495985, "Photon Sabre Tiger", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is Normal or Flip Summoned: You can add 1 \"Photon Sabre Tiger\" from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "photon sabre tiger" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If you do not control another \"Photon Sabre Tiger\", this card loses 800 ATK.",
    stat = { atk = -800 },
  }
end)
