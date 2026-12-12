package func.hell.hellMap.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.hell.hellMap.HellMapControl;
   import func.hell.hellMap.data.HellMapData;
   import func.hell.hellMap.data.HellMapTestConfigData;
   import func.hell.hellMap.data.HellMapTestConfigDataItem;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class ChooseSubUI extends CommonSubUI
   {
      
      private var m_btnVec:Vector.<SimpleButton> = new Vector.<SimpleButton>();
      
      private var m_txtChoose:F_label;
      
      public function ChooseSubUI(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_btnVec.push(m_content["fla_btn" + _loc1_]);
            m_btnVec[_loc1_ - 1].addEventListener("click",onBtnClick);
            m_btnVec[_loc1_ - 1].addEventListener("mouseOver",onBtnOver);
            m_btnVec[_loc1_ - 1].addEventListener("mouseOut",onBtnOut);
            _loc1_++;
         }
         m_txtChoose = new F_label(m_content["fla_txtChoose"]);
      }
      
      protected function onBtnOut(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         m_btnVec[_loc2_].alpha = 0;
      }
      
      private function onBtnOver(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         m_btnVec[_loc2_].alpha = 0.5;
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         var _loc2_:HellMapData = HellMapControl.getInstance().funcData;
         var _loc4_:HellMapTestConfigDataItem = HellMapTestConfigData.getInstance().getItem(_loc2_.curQuesId);
         _loc2_.curQuesId = _loc4_.optionJumpArr[_loc3_];
         _loc2_.quesCount++;
         if(_loc2_.quesCount < 8)
         {
            (m_parentPanel as HellMapTest).update();
         }
         else
         {
            HellMapControl.getInstance().requestTestResult();
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:HellMapData = HellMapControl.getInstance().funcData;
         var _loc4_:HellMapTestConfigDataItem = HellMapTestConfigData.getInstance().getItem(_loc2_.curQuesId);
         m_txtChoose.text = "";
         var _loc1_:String = "A";
         _loc3_ = 0;
         while(_loc3_ < _loc4_.optionArr.length)
         {
            m_txtChoose.text += String.fromCharCode(_loc1_.charCodeAt() + _loc3_) + "." + _loc4_.optionArr[_loc3_] + "\n";
            _loc3_++;
         }
      }
   }
}

