-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13204145, "Mimighoul Maker", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Reveal 2 Flip monsters with different names from your Deck, your opponent randomly picks 1 for you to Special Summon to their field in face-down Defense Position, and you add the other to your hand, then you can Special Summon 1 \"Mimighoul\" monster from your hand. If your opponent Special Summons a ",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = false } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
