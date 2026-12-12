package func.rechargeQuestion
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OneSoulSelectItem extends EventDispatcher
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_textSoulName:F_label;
      
      private var m_btnSelect:F_button;
      
      private var m_resetBitmap:ResetBitmap;
      
      public function OneSoulSelectItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_mcSoulHolder = m_content["fla_mcSoulHolder"] as MovieClip;
         m_textSoulName = new F_label(m_content["fla_textSoulName"] as TextField);
         m_btnSelect = new F_button(m_content["fla_btnSelect"] as SimpleButton);
         m_resetBitmap = new ResetBitmap();
         this.m_mcSoulHolder.addChild(m_resetBitmap);
         m_mcSoulHolder.mouseEnabled = false;
         m_mcSoulHolder.mouseChildren = false;
         var _loc3_:int = RechargeQuestionModule.getInstance().getSoulIdByIndex(this.m_index);
         var _loc2_:String = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc3_);
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(_loc3_);
         this.m_resetBitmap.getBitmapDataByStr(_loc2_);
         if(_loc1_)
         {
            this.m_textSoulName.text = _loc1_.name;
         }
         m_btnSelect.addEventListener("mouseDown",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(!m_btnSelect.selected)
         {
            this.dispatchEvent(new Event("select"));
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         this.m_btnSelect.selected = param1;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
   }
}

