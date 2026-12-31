// GENERATED from 24878656.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(24878656, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when an opponent's monster declares an attack: You can send 1 face-down card you control to the GY; destroy that opponent's monster.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          faceUp: false,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can activate 1 of these effects; ● From your hand, Deck, face-up Monster Zone, and/or GY, choose up to 2 monsters with \"Toy\" in their original names that can Set themselves from the hand as a Spell, and Set them in your Spell & Trap Zone as Spells.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy up to 2 cards in your Spell & Trap Zone."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 2,
            },
          },
        });
      }
    },
  });
}, { name: "Toy Box" });
