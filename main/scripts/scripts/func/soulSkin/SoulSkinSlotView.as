package func.soulSkin
{
   import data.GameData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.grid.F_gridSoulWithLevel;
   import uiComponent.text.F_label;
   
   public class SoulSkinSlotView
   {
      
      private var m_content:MovieClip;
      
      private var m_slotVec:Vector.<F_gridSoulWithLevel>;
      
      private var m_type:int;
      
      private var m_selectSlotId:int = -1;
      
      private var m_txtCombatFinal:F_label;
      
      private var m_txtCombatAdd:F_label;
      
      public function SoulSkinSlotView(param1:MovieClip, param2:int = 0)
      {
         super();
         m_content = param1;
         m_type = param2;
         initName();
      }
      
      public function get selectSlotId() : int
      {
         if(m_selectSlotId == -1)
         {
            return GameData.me.slotID;
         }
         return m_selectSlotId;
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_gridSoulWithLevel = null;
         var _loc3_:String = null;
         m_slotVec = new Vector.<F_gridSoulWithLevel>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            _loc3_ = "fla_mcSoulSlot" + _loc2_;
            _loc1_ = new F_gridSoulWithLevel(m_content[_loc3_]);
            _loc1_.m_slotId = _loc2_;
            _loc1_.addEventListener("click",onSlotClickHandler);
            m_slotVec.push(_loc1_);
            _loc2_++;
         }
         m_txtCombatFinal = new F_label(m_content["fla_textCombatPower"] as TextField);
         m_txtCombatAdd = new F_label(m_content["fla_textOrbmentCombat"] as TextField);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
      
      private function onSlotClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:F_gridSoulWithLevel = param1.currentTarget as F_gridSoulWithLevel;
         if(_loc3_.m_isEmpty == true)
         {
            return;
         }
         var _loc2_:int = int(_loc3_.m_slotId);
         m_selectSlotId = _loc2_;
         SoulSkinControl.getInstance().changeSlot(_loc2_);
      }
      
      public function refresh() : void
      {
         var _loc1_:F_gridSoulWithLevel = null;
         var _loc4_:SoulSlotData = null;
         var _loc2_:int = 0;
         var _loc3_:int = SoulSkinControl.getInstance().soulID;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = m_slotVec[_loc2_];
            _loc4_ = SoulModel.getInstance().getSoul(_loc2_ + 1);
            if(_loc4_ && _loc4_.ball)
            {
               _loc1_.enabled = true;
               _loc1_.update(_loc4_);
            }
            else
            {
               _loc1_.enabled = false;
               _loc1_.clear();
            }
            if(_loc2_ + 1 == _loc3_)
            {
               _loc1_.selected = true;
            }
            else
            {
               _loc1_.selected = false;
            }
            _loc2_++;
         }
         var _loc5_:SoulSlotData = SoulModel.getInstance().getSoul(_loc3_);
         if(!_loc5_)
         {
            return;
         }
         SoulAttrCalculater.getInstance().calcAttr(_loc5_.ball);
         m_txtCombatFinal.text = SoulAttrCalculater.getInstance().combat.toString();
         m_txtCombatAdd.text = SoulAttrCalculater.getInstance().combatSkin.toString();
      }
   }
}

