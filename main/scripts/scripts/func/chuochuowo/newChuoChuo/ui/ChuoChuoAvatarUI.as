package func.chuochuowo.newChuoChuo.ui
{
   import cfg.Global;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.mallActivity.MallMainViewControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonMouseZoom;
   import ui.prompt.BasicPrompt;
   import utils.easing.TweenUtil;
   
   public class ChuoChuoAvatarUI extends EventDispatcher
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcChuoChuoGun:MovieClip;
      
      private var m_mouseZoom:CommonMouseZoom;
      
      private var m_currentAvatarId:int = 0;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,20,20,6,1,true)];
      
      private var m_mcContainer:MovieClip;
      
      private var m_promt:BasicPrompt;
      
      private var m_delayExtra:Boolean = false;
      
      private var m_currentBitmap:ResetBitmap;
      
      public function ChuoChuoAvatarUI(param1:MovieClip, param2:int, param3:MovieClip)
      {
         super();
         this.m_content = param1;
         m_mcContainer = m_content["fla_mcContainer"];
         m_content.gotoAndStop(1);
         m_content.addEventListener("click",onMouseClick);
         this.m_index = param2;
         this.m_mcChuoChuoGun = param3;
         m_content.addEventListener("mouseUp",onMouseUp);
         m_content.addEventListener("mouseDown",onMouseDown);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_mcChuoChuoGun.gotoAndStop(1);
         m_mouseZoom = new CommonMouseZoom(m_content,m_mcChuoChuoGun,false);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_content.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_content.filters = [];
      }
      
      protected function onMouseDown(param1:MouseEvent) : void
      {
         if(m_mcChuoChuoGun.currentFrame % 2 == 1)
         {
            m_mcChuoChuoGun.gotoAndStop(m_mcChuoChuoGun.currentFrame + 1);
         }
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         if(m_mcChuoChuoGun.currentFrame % 2 == 0)
         {
            m_mcChuoChuoGun.gotoAndStop(m_mcChuoChuoGun.currentFrame - 1);
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(ChuoChuoWoModule.getInstance().checkCanChuo())
         {
            ChuoChuoWoModule.getInstance().m_tenClick = false;
            ChuoChuoWoModule.getInstance().requestScratchSoul([m_index]);
            m_content.addEventListener("enterFrame",onEnterFrame);
            m_content.gotoAndPlay(1);
            ChuoChuoWoModule.getInstance().lockStatus(true);
            m_content.removeEventListener("click",onMouseClick);
         }
         else if(ChuoChuoWoModule.getInstance().funcData.checkLeaveTime() == false)
         {
            if(ChuoChuoWoModule.getInstance().currentGunzi == 0)
            {
               _loc3_ = "每消费30元宝获得一个金锤子哦";
               _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onShop);
               _loc2_.yesLabel = "商城逛逛";
               _loc2_.noLabel = "取消";
            }
            else
            {
               _loc3_ = "可在【双相归一】活动中的月下灯铺中兑换获得 ，点击“现在就去”就跳转到这个兑换界面";
               _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,onPlay);
               _loc2_.yesLabel = "现在就去";
               _loc2_.noLabel = "取消";
            }
            m_promt = PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function onPlay() : void
      {
         m_promt.hide();
         PromptWindowControl.getInstance().removePrompt(m_promt.promptMessage);
         ChuoChuoWoModule.getInstance().closePanel();
         ZhenZhangLiaoControl.getInstance().openPanelByPage(3);
      }
      
      private function onShop() : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         if(_loc2_.currentFrame == _loc2_.totalFrames)
         {
            _loc2_.gotoAndStop(1);
            _loc2_.removeEventListener("enterFrame",onEnterFrame);
            ChuoChuoWoModule.getInstance().lockStatus(false);
         }
         else if(_loc2_.currentFrame == 38)
         {
            startToFly();
         }
      }
      
      private function startToFly() : void
      {
         var _loc1_:Point = m_content.localToGlobal(new Point(0,0));
         var _loc2_:Point = ChuoChuoWoModule.getInstance().getEndPoint(m_currentAvatarId);
         if(m_currentBitmap == null)
         {
            m_content.gotoAndStop(m_content.totalFrames);
            m_delayExtra = true;
            ChuoChuoWoModule.getInstance().lockStatus(true);
            return;
         }
         m_currentBitmap.alpha = 1;
         m_currentBitmap.x = _loc1_.x + 25;
         m_currentBitmap.y = _loc1_.y + 35;
         Global.g_Stage.addChild(m_currentBitmap);
         if(_loc2_)
         {
            TweenUtil.tweenTo(m_currentBitmap,0.5,{
               "x":_loc2_.x,
               "y":_loc2_.y,
               "width":36,
               "height":36,
               "autoAlpha":0.6,
               "onComplete":shineTheGotGrid
            });
         }
      }
      
      private function shineTheGotGrid(param1:Object) : void
      {
         m_content.addEventListener("click",onMouseClick);
         m_content.gotoAndStop(1);
         m_currentBitmap.visible = false;
         Global.g_Stage.removeChild(m_currentBitmap);
         m_currentBitmap = null;
         ChuoChuoWoModule.getInstance().updateTheGotGrid(m_currentAvatarId);
      }
      
      public function receiveChuoChuo(param1:int) : void
      {
         m_currentAvatarId = param1;
         if(m_currentBitmap)
         {
            m_currentBitmap = null;
         }
         m_currentBitmap = ChuoChuoWoModule.getInstance().getResetBitmap(m_currentAvatarId,25,35);
         m_mcContainer.addChild(m_currentBitmap);
         if(m_delayExtra)
         {
            startToFly();
            m_delayExtra = false;
         }
      }
   }
}

