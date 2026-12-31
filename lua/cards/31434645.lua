-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31434645, "Cursed Eldland", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You cannot declare attacks, except with Zombie monsters. You can only use each of the following effects of \"Cursed Eldland\" once per turn.\n\u{25cf} You can pay 800 LP; add 1 \"Eldlich\" monster or 1 \"Golden Land\" Spell/Trap from your Deck to your hand.\n\u{25cf} If this card is sent from the Spell & Trap Zone to the",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "eldlich", "golden land" }, kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "eldlich", "golden land" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
