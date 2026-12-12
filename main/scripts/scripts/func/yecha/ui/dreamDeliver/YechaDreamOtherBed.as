package func.yecha.ui.dreamDeliver
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.yecha.YechaControl;
   import func.yecha.data.YechaData;
   import func.yecha.protocal.YechaSend;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class YechaDreamOtherBed extends CommonSubUI
   {
      
      private var m_mcHand:MovieClip;
      
      private var m_btnPutin:SimpleButton;
      
      private var m_txtDreamBagNum:TextField;
      
      private var m_funcData:YechaData;
      
      private var m_mcBag:MovieClip;
      
      private var m_mcPut:MovieClip;
      
      public function YechaDreamOtherBed(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcPut = m_content["fla_mcPut"];
         m_mcBag = m_mcPut["fla_mcBag"] as MovieClip;
         m_mcHand = m_mcPut["fla_mcHand"];
         m_mcPut.visible = false;
         m_btnPutin = m_content["fla_btnPutIn"];
         m_txtDreamBagNum = m_content["fla_txtDreamBagNum"];
         m_btnPutin.addEventListener("click",onPutinClick);
         m_funcData = YechaControl.getInstance().funcData;
      }
      
      private function onPutinClick(param1:MouseEvent) : void
      {
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var _pid:int;
         var evt:MouseEvent = param1;
         var checkAndOpen:* = function():void
         {
            if(m_funcData.myDreamBagData.checkHaveGetBag())
            {
               return;
            }
            m_parentPanel.hide();
            YechaControl.getInstance().showFuncPanel(2);
         };
         var onRelease:* = function(param1:* = null):void
         {
            m_mcHand.gotoAndStop(1);
            DelayManage.getInstance().doDelay(300,onDispear);
         };
         var onDispear:* = function(param1:* = null):void
         {
            m_mcPut.visible = false;
            YechaSend.request_dream_bag_give_bag(_pid);
         };
         if(m_funcData.myDreamBagData.dreamBagNum <= 0)
         {
            _str = "每天可以在夜叉王那里领取10个梦袋\n快去做个快乐的美梦快递员";
            _prompt = new PromptMsgCanCallBack(_str,"系统提示",3);
            _prompt.yesLabel = "确定";
            _prompt.yesCallBack = checkAndOpen;
            PromptWindowControl.getInstance().prompt(_prompt);
            PromptControl.getInstance().autoDestroyText("");
            return;
         }
         _pid = int(YechaControl.getInstance().funcData.currentShowKingdomData.playerData.id);
         m_mcPut.visible = true;
         m_mcPut.x = 95;
         m_mcPut.y = 188;
         m_mcHand.gotoAndStop(2);
         TweenUtil.tweenTo(m_mcPut,1,{
            "x":-4,
            "y":-27,
            "onComplete":onRelease
         });
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         m_txtDreamBagNum.text = m_funcData.myDreamBagData.dreamBagNum.toString();
      }
   }
}

