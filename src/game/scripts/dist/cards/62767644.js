// GENERATED from 62767644.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pick, kit_target } from '../kit.js';

export default defineCard(62767644, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can place 1 \"Obsidim, the Ashened City\" from your Deck, face-up in either Field Zone. You can target 1 face-up card your opponent controls and 1 Level 8 or higher DARK Pyro monster in your GY; send that card on the field to the GY, and if you do, Special Summon that ",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "opponent",
        filter: {
          race: "Pyro",
          attribute: "DARK",
          kind: "monster",
          levelMin: 8,
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      let $0;
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: "grave",
        filter: {
          kind: "monster",
          excludeSelf: true,
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "defense",
          });
        }
      }
    },
  });
}, { name: "Inferno of the Ashened" });
