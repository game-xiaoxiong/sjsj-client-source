package func.shootGame.ui
{
   import cfg.Global;
   import control.DelayManage;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.mallActivity.MallMainViewControl;
   import func.shootGame.ShootGameControl;
   import func.shootGame.data.ShootGameData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class ShootGameHead extends CommonSubUI
   {
      
      private var m_animationContainer:MovieClip;
      
      private var m_container:MovieClip;
      
      private var m_resetBmp:ResetBitmap;
      
      private var m_mcBroke:MovieClip;
      
      public function ShootGameHead(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mcBroke = m_content["fla_mcBroke"];
         m_mcBroke.stop();
         m_mcBroke.visible = false;
         m_container = m_content["fla_mcContainer"];
         m_resetBmp = new ResetBitmap();
         m_container.addChild(m_resetBmp);
         m_content.addEventListener("click",onMouseClick);
         m_animationContainer = m_content["fla_mcAnimation"];
         m_content.addEventListener("mouseOver",onMouseOver);
      }
      
      public function recoverHead() : void
      {
         m_content.addEventListener("click",onMouseClick);
         m_container.alpha = 1;
         m_container.scaleX = 1;
         m_container.scaleY = 1;
         m_container.rotation = 0;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         var _index:int;
         var _str:String;
         var _prompt:PromptMsgCanCallBack;
         var evt:MouseEvent = param1;
         var realToBuy:* = function():void
         {
            m_parentPanel.hide();
            MallMainViewControl.getInstance().openMallMainView();
         };
         switch(ShootGameControl.getInstance().checkCanShoot())
         {
            case 0:
               m_content.removeEventListener("click",onMouseClick);
               m_mcBroke.visible = true;
               m_mcBroke.gotoAndPlay(1);
               m_mcBroke.addFrameScript(m_mcBroke.totalFrames - 1,onBrokeEnd);
               ShootGameControl.getInstance().requestType = 1;
               ShootGameControl.getInstance().shoot(1);
               TweenUtil.tweenTo(m_container,1,{"alpha":0});
               _index = ShootGameControl.getInstance().currentHeadIndex.indexOf(m_uiIndex);
               ShootGameControl.getInstance().currentHeadIndex.splice(_index,1);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("背包满");
               break;
            case 2:
               _str = "您的蹴鞠门票已用完,每消费30元宝可获得1张门票哦~";
               _prompt = new PromptMsgCanCallBack(_str,"温馨提示",4);
               _prompt.yesLabel = "商城逛逛";
               _prompt.noLabel = "取消";
               _prompt.yesCallBack = realToBuy;
               PromptWindowControl.getInstance().prompt(_prompt);
         }
      }
      
      private function onBrokeEnd() : void
      {
         m_mcBroke.visible = false;
         m_mcBroke.stop();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = ShootGameControl.getInstance().getAnimation("ShootGame_Animation_Aim");
         if(_loc2_.parent == m_animationContainer)
         {
            return;
         }
         _loc2_.mouseChildren = false;
         _loc2_.mouseEnabled = false;
         m_animationContainer.addChild(_loc2_);
         _loc2_.gotoAndPlay(1);
      }
      
      override public function abs_update() : void
      {
         super.abs_update();
         var _loc1_:int = int(ShootGameData.HEAD_SOUL_ID[m_uiIndex - 1]["id"]);
         var _loc2_:String = DataSoulAvatarControl.getInstance().getBattleAvatar(_loc1_);
         m_resetBmp.getBitmapDataByStr(_loc2_);
      }
      
      public function showTalk() : void
      {
         var _loc1_:MovieClip = ShootGameControl.getInstance().getAnimation("ShootGame_Animation_Talk");
         var _loc2_:TextField = _loc1_["fla_txtContent"];
         _loc2_.wordWrap = true;
         _loc2_.text = ShootGameData.HEAD_SOUL_ID[m_uiIndex - 1]["talk"];
         if(_loc1_.parent)
         {
            _loc1_.parent.removeChild(_loc1_);
         }
         _loc1_.visible = true;
         Global.g_SceneManager.addChildToScene(_loc1_,10);
         _loc1_.x = m_container.localToGlobal(new Point(10,10)).x;
         _loc1_.y = m_container.localToGlobal(new Point(10,10)).y;
         DelayManage.getInstance().doDelay(2500,hideTalk);
      }
      
      private function hideTalk() : void
      {
         var _loc1_:MovieClip = ShootGameControl.getInstance().getAnimation("ShootGame_Animation_Talk");
         if(_loc1_.parent)
         {
            _loc1_.parent.removeChild(_loc1_);
         }
      }
   }
}

