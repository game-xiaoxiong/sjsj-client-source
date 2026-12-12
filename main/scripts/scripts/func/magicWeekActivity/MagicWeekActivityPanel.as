package func.magicWeekActivity
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.topButton.TopButtonControl;
   import uiComponent.checkBox.CheckBoxProxy;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   
   public class MagicWeekActivityPanel extends CommonWindow
   {
      
      private var m_vecItem:Vector.<MagicWeekActivityItem>;
      
      private var m_btnReward:SimpleButton;
      
      private var m_mcGridReward:F_absGrid;
      
      private var m_checkBox:CheckBoxProxy;
      
      private var m_mcActivated:MovieClip;
      
      private var m_txtTime:TextField;
      
      private var m_state:Boolean;
      
      private var m_descTime:MovieClip;
      
      private var freeSignCount:int;
      
      private var signCost:int;
      
      private var openCost:int;
      
      public function MagicWeekActivityPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         super.abs_initChildrenName();
         m_vecItem = new Vector.<MagicWeekActivityItem>();
         _loc5_ = 0;
         while(_loc5_ < 7)
         {
            m_vecItem.push(new MagicWeekActivityItem(m_mainView["fla_mcWeekCardItem" + _loc5_],_loc5_));
            _loc5_++;
         }
         m_checkBox = new CheckBoxProxy(m_mainView["fla_checkBox"]);
         m_checkBox.select = MagicWeekActivityControl.getInstance().upWindowMode;
         m_checkBox.addEventListener("click",onClick);
         m_btnReward = m_mainView["fla_btnActivate"];
         m_btnReward.addEventListener("click",onActivate);
         m_txtTime = m_mainView["fla_txtTime"];
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(57);
         var _loc6_:String = _loc1_["Param1"];
         var _loc4_:Array = _loc6_.split(";");
         _loc2_ = [];
         _loc3_ = [];
         _loc2_ = _loc4_[0].split(",");
         _loc3_ = _loc4_[1].split(",");
         m_txtTime.text = "限购时间：" + _loc2_[0] + "." + _loc2_[1] + " - " + _loc3_[0] + "." + _loc3_[1];
         inData();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         m_state = !m_checkBox.select;
         if(m_state)
         {
            _loc2_ = 0;
         }
         else
         {
            _loc2_ = 1;
         }
         MagicWeekActivityControl.getInstance().upWindowMode = _loc2_;
         MagicWeekActivitySend.requestButtonOpen(_loc2_);
      }
      
      private function onActivate(param1:MouseEvent) : void
      {
         var _loc3_:String = "您确定使用" + openCost + "个元宝开启周卡吗？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onOK2);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOK2() : void
      {
         MagicWeekActivitySend.requestCardOpen();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MagicWeekActivity";
         mainViewClass = "MagicWeekActivityPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function inData() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:Object = MagicWeekActivityControl.getInstance().weekData;
         if(!_loc1_)
         {
            return;
         }
         MagicWeekActivityControl.getInstance().freeSignCount = int(_loc1_["FreeSignCnt"]);
         MagicWeekActivityControl.getInstance().signCost = int(_loc1_["SignCost"]);
         openCost = int(_loc1_["OpenCost"]);
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            _loc3_ = StringUtil.extractStringToNumberInArray(_loc1_["Day" + (_loc2_ + 1)]);
            m_vecItem[_loc2_].setdate(_loc3_);
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         var _loc2_:int = MagicWeekActivityControl.getInstance().startTime;
         if(_loc2_ != 0)
         {
            m_btnReward.visible = false;
            m_txtTime.text = "领取时间：" + getTimeSrting(_loc2_);
         }
         var _loc5_:Array = MagicWeekActivityControl.getInstance().signArr;
         var _loc1_:int = MagicWeekActivityControl.getInstance().nowday;
         if(_loc5_)
         {
            _loc3_ = 0;
            while(_loc3_ < 7)
            {
               _loc4_ = 0;
               if(_loc3_ > 1)
               {
                  if(_loc5_[_loc3_] != _loc5_[_loc3_ - 1] && _loc5_[_loc3_] == 0 && _loc3_ < _loc1_ - 3)
                  {
                     _loc4_ = 3;
                  }
                  else
                  {
                     _loc4_ = int(_loc5_[_loc3_]);
                  }
               }
               else
               {
                  _loc4_ = int(_loc5_[_loc3_]);
               }
               m_vecItem[_loc3_].update(_loc4_);
               _loc3_++;
            }
         }
      }
      
      private function getTimeSrting(param1:int) : String
      {
         var _loc2_:Date = new Date();
         _loc2_.setTime(param1 * 1000);
         var _loc3_:Date = new Date();
         _loc3_.setTime((param1 + 777600) * 1000);
         return _loc2_.month + 1 + "月" + _loc2_.date + "日--" + (_loc3_.month + 1) + "月" + _loc3_.date + "日";
      }
   }
}

