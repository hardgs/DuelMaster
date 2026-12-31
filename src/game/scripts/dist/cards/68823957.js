// GENERATED from 68823957.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(68823957, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "when your opponent activates a card or effect that targets exactly 1 Set monster you control (and no other cards), or when a Set monster you control is targeted for an attack by an opponent's monster: You can send this card from your hand or face-up from your field to the Graveyard, then target anot",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While you control a Set monster, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
}, { name: "Subterror Nemesis Defender" });
