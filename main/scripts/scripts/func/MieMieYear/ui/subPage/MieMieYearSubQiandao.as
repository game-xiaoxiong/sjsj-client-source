package func.MieMieYear.ui.subPage
{
   import cfg.Global;
   import common.php_interface.PayJs;
   import control.prompt.PromptWindowControl;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.signIn.SignInControl;
   import net.protocol.signIn.SignInSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.grid.F_absGrid;
   import utils.StringUtil;
   import wx.core.UIComponent;
   
   public class MieMieYearSubQiandao extends CommonSubUI
   {
      
      private static var SIGN_REWARD_ARR:Array;
      
      private var m_txtSignDay:TextField;
      
      private var m_txtFuckHorse:TextField;
      
      private var m_gridToday:F_absGrid;
      
      private var m_gridVec:Vector.<F_absGrid>;
      
      private var m_btnSign:SimpleButton;
      
      private var m_btnShow:SimpleButton;
      
      private var m_mcGot:MovieClip;
      
      private var m_btnActivate:SimpleButton;
      
      private var m_btngGetReward:SimpleButton;
      
      private var m_isFirst:Boolean = true;
      
      public function MieMieYearSubQiandao(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         super.abs_initChildrenName();
         var _loc1_:Object = TopButtonControl.getInstance().getActitiyDataByActId(3);
         SIGN_REWARD_ARR = StringUtil.extractStringToNumberArray(_loc1_["Param1"]);
         m_gridVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 4)
         {
            m_gridVec.push(new F_absGrid(0,m_content["fla_grid" + _loc2_]));
            _loc3_ = SignInControl.getInstance().getPropIdByDays(SIGN_REWARD_ARR[_loc2_ - 1])[0];
            m_gridVec[_loc2_ - 1].addOrUpdateIcon(_loc3_);
            _loc2_++;
         }
         m_mcGot = m_content["fla_mcGot"];
         m_mcGot.enabled = false;
         m_mcGot.mouseEnabled = false;
         m_gridToday = new F_absGrid(0,m_content["fla_gridTody"]);
         m_btnSign = m_content["fla_btnSign"];
         m_btnSign.addEventListener("click",onSignClick);
         m_btnShow = m_content["fla_btnShow"];
         m_btnShow.visible = false;
         m_btnShow.addEventListener("click",onShowClick);
         m_txtSignDay = m_content["fla_txtSignDay"];
         m_txtFuckHorse = m_content["fla_txtFuckHorse"];
         Global.g_LocalEvents.addEventListener("UPDATE_OLD_PLAYER_SING",onUpdate);
      }
      
      private function onUpdate(param1:LocalEvent) : void
      {
         abs_update();
      }
      
      private function onActivateClick(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      private function onGetRewardClick(param1:MouseEvent) : void
      {
         SignInSend.sendHandleRequest("get",7);
      }
      
      private function onShowClick(param1:MouseEvent) : void
      {
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var onOk:* = function():void
         {
            SignInSend.sendFreeRequest();
         };
         if(SignInControl.getInstance().isFirst)
         {
            SignInSend.sendFreeRequest();
         }
         else
         {
            _prompt = new PromptMsgCanCallBack("是否花费10元宝进行补签？","提示",2,onOk);
            _prompt.yesLabel = "确定";
            _prompt.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function onSignClick(param1:MouseEvent) : void
      {
         if(SignInControl.getInstance().all_status[SignInControl.getInstance().sign_days] == 2)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("已领取");
         }
         else
         {
            SignInSend.sendHandleRequest("get",SignInControl.getInstance().sign_days);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "MieMieYear";
         m_className = "MieMieYearSub_2_Mc";
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         var _loc6_:PropBaseData = null;
         var _loc5_:Boolean = false;
         var _loc2_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.abs_update();
         _loc1_ = SignInControl.getInstance().sign_days;
         if(_loc1_ > 0)
         {
            if(_loc1_ > SIGN_REWARD_ARR[3])
            {
               _loc1_ = int(SIGN_REWARD_ARR[3]);
            }
            _loc6_ = SignInControl.getInstance().getPropIdByDays(_loc1_)[0];
            m_gridToday.addOrUpdateIcon(_loc6_);
            _loc5_ = SignInControl.getInstance().all_status[_loc1_] == 2;
            m_mcGot.visible = _loc5_;
            m_txtSignDay.text = SignInControl.getInstance().sign_days.toString();
            _loc3_ = 0;
            _loc4_ = 0;
            while(_loc4_ < SIGN_REWARD_ARR.length)
            {
               _loc3_ = SIGN_REWARD_ARR[_loc4_] - SignInControl.getInstance().sign_days;
               if(_loc3_ > 0)
               {
                  _loc2_ = SignInControl.getInstance().getPropIdByDays(SIGN_REWARD_ARR[_loc4_])[0];
                  break;
               }
               _loc4_++;
            }
            if(_loc5_ == true && SignInControl.getInstance().isShow == 1)
            {
               m_btnSign.visible = false;
               m_btnShow.visible = true;
            }
            else
            {
               m_btnSign.visible = true;
               m_btnShow.visible = false;
            }
            if(_loc2_)
            {
               m_txtFuckHorse.text = StringUtil.format("距离拿{0}还有{1}天",_loc2_.name,_loc3_);
            }
            else
            {
               m_txtFuckHorse.text = StringUtil.format("奖励已全部领取完");
            }
         }
      }
   }
}

