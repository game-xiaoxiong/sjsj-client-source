package func.passTitle
{
   import cfg.Global;
   import data.GameData;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.passTitle.data.PassTitleData;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   
   public class PassTitleSelectItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_selsectId:int;
      
      private var m_position:MovieClip;
      
      private var m_btnDown:F_button;
      
      private var m_mcFashion:MovieClip;
      
      private var m_mcTitle:MovieClip;
      
      private var m_bitmapTitle:Bitmap;
      
      private var m_titleData:PassTitleData;
      
      private var TITLE_WIDTH:int = 80;
      
      private var TITLE_HEIGHT:int = 40;
      
      public function PassTitleSelectItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initUI();
      }
      
      private function initUI() : void
      {
         m_mcFashion = m_content["fla_mcPlayerPassTitle"];
         m_bitmapTitle = new Bitmap();
         m_position = m_content["fla_txtPosition"];
         m_position.gotoAndStop(m_index);
         m_btnDown = new F_button(m_content["fla_btnDown"] as SimpleButton);
         m_btnDown.addEventListener("click",onBtnDown);
         m_mcFashion.addEventListener("click",onPreview);
      }
      
      private function onPreview(param1:MouseEvent) : void
      {
         var _loc2_:int = PassTitleControl.getInstance().selectTitleId;
         if(_loc2_ < 0)
         {
            PromptControl.getInstance().autoDestroyText("您当前没有选中称号");
         }
         else if(PassTitleControl.getInstance().checkPositionTitleId(m_index,_loc2_))
         {
            PassTitleControl.getInstance().isShowSelect(m_index,false);
            setPlayerPassTitle(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("同一个称号不能重复放置");
         }
      }
      
      private function onBtnDown(param1:MouseEvent) : void
      {
         PassTitleControl.getInstance().isShowSelect(m_index,true);
         if(m_titleData)
         {
            if(m_titleData.showType == 2)
            {
               if(this.m_mcTitle && this.m_mcTitle.parent)
               {
                  trace("父节点:",this.m_mcTitle.parent.name);
                  this.m_mcTitle.parent.removeChild(this.m_mcTitle);
                  this.m_mcTitle = null;
                  PassTitleControl.getInstance().setDowmState(true);
                  PassTitleControl.getInstance().destoryPositionTitleId(m_index);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("您当前没有放置称号");
               }
            }
            else if(this.m_bitmapTitle && this.m_bitmapTitle.parent)
            {
               this.m_bitmapTitle.parent.removeChild(this.m_bitmapTitle);
               this.m_bitmapTitle.bitmapData = null;
               PassTitleControl.getInstance().setDowmState(true);
               PassTitleControl.getInstance().destoryPositionTitleId(m_index);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("您当前没有放置称号");
            }
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("您当前没有放置称号");
         }
         this.update();
      }
      
      public function setPlayerPassTitle(param1:int) : void
      {
         if(this.m_mcTitle && this.m_mcTitle.parent)
         {
            this.m_mcTitle.parent.removeChild(this.m_mcTitle);
            this.m_mcTitle = null;
         }
         if(this.m_bitmapTitle && this.m_bitmapTitle.parent)
         {
            this.m_bitmapTitle.parent.removeChild(this.m_bitmapTitle);
            this.m_bitmapTitle.bitmapData = null;
         }
         m_selsectId = param1;
         drawPassTitle();
      }
      
      private function drawPassTitle() : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         var _loc3_:PassTitleData = PassTitleData.getTitleDataById(m_selsectId);
         var _loc1_:int = PassTitleControl.getInstance().selectNation;
         m_titleData = _loc3_;
         if(_loc3_)
         {
            if(_loc3_.showType == 2)
            {
               if(_loc3_.nation > 0)
               {
                  if(_loc1_ == 0)
                  {
                     _loc1_ = int(GameData.me.country);
                  }
                  m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc1_ + "_" + _loc3_.resId) as MovieClip;
               }
               else
               {
                  m_mcTitle = Global.g_ResourcesManager.getResForDisObj("Fla_Interface1_PassTitle_" + _loc3_.resId) as MovieClip;
               }
               _loc2_ = PassTitleData.getTitleScale(_loc3_.titleId);
               m_mcTitle.scaleX = _loc2_;
               m_mcTitle.scaleY = _loc2_;
               m_mcTitle.x = TITLE_WIDTH - (m_mcTitle.width - TITLE_WIDTH) + 20;
               m_mcTitle.y = TITLE_HEIGHT - m_mcTitle.height / 2 - 10;
               m_mcFashion.addChild(m_mcTitle);
            }
            else
            {
               if(_loc3_.nation > 0)
               {
                  if(_loc1_ == 0)
                  {
                     _loc1_ = int(GameData.me.country);
                  }
                  m_bitmapTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc1_ + "_" + _loc3_.resId);
               }
               else
               {
                  m_bitmapTitle.bitmapData = Global.g_ResourcesManager.getResForBitmap("Fla_Interface1_PassTitle_" + _loc3_.resId);
               }
               _loc2_ = PassTitleData.getTitleScale(_loc3_.titleId);
               m_bitmapTitle.scaleX = _loc2_;
               m_bitmapTitle.scaleY = _loc2_;
               m_bitmapTitle.x = TITLE_WIDTH - (m_bitmapTitle.width - TITLE_WIDTH) + 20;
               m_bitmapTitle.y = TITLE_HEIGHT - m_bitmapTitle.height / 2 - 10;
               m_mcFashion.addChild(m_bitmapTitle);
            }
            PassTitleControl.getInstance().updateWuShuangBgState(true);
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         var _loc2_:Boolean = PassTitleControl.getInstance()._downState;
         if(m_index == 1 && _loc2_ == false)
         {
            _loc1_ = PassTitleControl.getInstance().m_titleId1;
            PassTitleControl.getInstance().isShowSelect(m_index,_loc1_ == 0);
            setPlayerPassTitle(_loc1_);
         }
         if(m_index == 2 && _loc2_ == false)
         {
            _loc1_ = PassTitleControl.getInstance().m_titleId2;
            PassTitleControl.getInstance().isShowSelect(m_index,_loc1_ == 0);
            setPlayerPassTitle(_loc1_);
         }
      }
   }
}

