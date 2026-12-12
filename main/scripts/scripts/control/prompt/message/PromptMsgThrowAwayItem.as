package control.prompt.message
{
   import control.HintTextControl;
   import control.mouse.IMIMoveable;
   import data.propData.PropBaseData;
   import net.protocol.goods.Send;
   import ui.backpack.BackpackControl;
   import ui.properties.TypeSetting;
   import ui.shortcut.ShortcutControl;
   
   public class PromptMsgThrowAwayItem extends AbsPromptMessage
   {
      
      private var m_data:PropBaseData;
      
      private var m_target:IMIMoveable;
      
      private var m_panelID:int;
      
      public function PromptMsgThrowAwayItem(param1:int, param2:PropBaseData, param3:IMIMoveable)
      {
         super();
         this.m_panelID = param1;
         this.m_data = param2;
         this.m_target = param3;
         this.m_target.moveable = false;
         this.m_type = 4;
         isModal = true;
         BackpackControl.getInstance().updateTidyButtonDisabled();
      }
      
      override public function get title() : String
      {
         return "丢弃物品";
      }
      
      override public function get content() : String
      {
         var _loc1_:String = HintTextControl.getInstance().getHintTextById(701).text;
         var _loc2_:String = "$1";
         var _loc3_:String = this.m_data.name;
         if(this.m_data.curHeapNum > 1)
         {
            _loc3_ += "x" + this.m_data.curHeapNum;
         }
         _loc3_ = TypeSetting.nameQuality("[" + _loc3_ + "]",this.m_data.quality);
         while(_loc1_.indexOf(_loc2_) != -1)
         {
            _loc1_ = _loc1_.replace(_loc2_,_loc3_);
         }
         return _loc1_;
      }
      
      override public function onOk(param1:Object = null) : void
      {
         BackpackControl.getInstance().updateTidyButtonEnabled();
         Send.delProp(this.m_panelID,this.m_data.index,this.m_data.curHeapNum);
      }
      
      override public function onCancel() : void
      {
         ShortcutControl.getInstance().hideGrids();
         BackpackControl.getInstance().updateTidyButtonEnabled();
         this.m_target.moveable = true;
      }
      
      override public function onClose() : void
      {
         this.onCancel();
      }
   }
}

