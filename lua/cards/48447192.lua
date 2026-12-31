-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48447192, "Sword of Sparkles", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "Equip only to an \"X-Saber\" monster. If it destroys an opponent's monster by battle, you can destroy 1 card your opponent controls. You can Tribute 1 monster you control to return this card from your Graveyard to the top of your Deck.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { names = { "x-saber" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "me", where = { "deck", "grave" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
