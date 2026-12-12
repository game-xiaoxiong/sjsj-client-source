package func.blessingWall
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class OneBlessingItem extends EventDispatcher
   {
      
      private var m_tip:F_itemTip;
      
      private var m_content:MovieClip;
      
      private var m_textBlessing:F_label;
      
      private var m_btnSelected:F_button;
      
      private var m_currentDay:int;
      
      private var m_index:int;
      
      public function OneBlessingItem(param1:MovieClip, param2:int)
      {
         super();
         this.m_index = param2;
         m_content = param1;
         m_tip = new F_itemTip(m_content);
         m_tip.tipContent = "点击选择当前祝福语";
         m_textBlessing = new F_label(m_content["fla_textBlessing"] as TextField);
         var _loc3_:TextFormat = m_textBlessing.textField.defaultTextFormat;
         _loc3_.bold = true;
         m_textBlessing.textField.defaultTextFormat = _loc3_;
         m_btnSelected = new F_button(m_content["fla_btnSelected"] as SimpleButton);
         m_btnSelected.addEventListener("click",onSelected);
      }
      
      private function onSelected(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event("select"));
      }
      
      public function set selected(param1:Boolean) : void
      {
         m_btnSelected.selected = param1;
      }
      
      public function get selected() : Boolean
      {
         return this.m_btnSelected.selected;
      }
      
      public function get currentDay() : int
      {
         return this.m_currentDay;
      }
      
      public function get index() : int
      {
         return this.m_index;
      }
      
      public function resetDay(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         this.m_currentDay = (param1 - 1) % 14 + 1;
         var _loc2_:String = "";
         _loc2_ = BlessingWallControl.getInstance().getBlessingWord(m_currentDay);
         this.m_textBlessing.text = _loc2_;
         this.m_tip.tipContent = _loc2_;
      }
   }
}

