package func.newOrbment
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   
   public class NewOrbmentAttr
   {
      
      private var m_content:MovieClip;
      
      private var m_mcAttrVec:Vector.<F_label>;
      
      private var m_txtCombatFinal:F_label;
      
      private var m_txtCombatAdd:F_label;
      
      public function NewOrbmentAttr(param1:MovieClip)
      {
         super();
         m_content = param1;
         initPanel();
      }
      
      protected function initPanel() : void
      {
         var _loc1_:int = 0;
         m_mcAttrVec = new Vector.<F_label>();
         _loc1_ = 0;
         while(_loc1_ <= 7)
         {
            m_mcAttrVec.push(new F_label(m_content["fla_textAttr" + _loc1_] as TextField));
            _loc1_++;
         }
         m_txtCombatFinal = new F_label(m_content["fla_textCombatPower"] as TextField);
         m_txtCombatAdd = new F_label(m_content["fla_textOrbmentCombat"] as TextField);
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = NewOrbmentControl.getInstance().panelData.slotId;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         if(!_loc3_)
         {
            return;
         }
         SoulAttrCalculater.getInstance().calcAttr(_loc3_.ball);
         _loc1_ = 0;
         while(_loc1_ <= 7)
         {
            m_mcAttrVec[_loc1_].text = SoulAttrCalculater.getInstance().getFinalAttr(_loc1_).toString();
            _loc1_++;
         }
         m_txtCombatFinal.text = SoulAttrCalculater.getInstance().combat.toString();
         m_txtCombatAdd.text = SoulAttrCalculater.getInstance().combatOrbment.toString();
      }
      
      public function updateBySlotId(param1:int) : void
      {
         var _loc2_:int = 0;
         param1 = param1;
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         if(!_loc3_)
         {
            return;
         }
         SoulAttrCalculater.getInstance().calcAttr(_loc3_.ball);
         _loc2_ = 0;
         while(_loc2_ <= 7)
         {
            m_mcAttrVec[_loc2_].text = SoulAttrCalculater.getInstance().getFinalAttr(_loc2_).toString();
            _loc2_++;
         }
         m_txtCombatFinal.text = SoulAttrCalculater.getInstance().combat.toString();
         m_txtCombatAdd.text = SoulAttrCalculater.getInstance().combatOrbment.toString();
      }
   }
}

