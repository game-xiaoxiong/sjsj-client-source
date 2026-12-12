package Loading
{
   import animation.BitmapTweenControl;
   import cfg.UnicomCode;
   import com.unicom.UnicomRateCount;
   import cookie.CacheData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import utils.DisplayObjectUtils;
   
   public class LProgressBar extends Sprite
   {
      
      public var allMc:Vector.<Object>;
      
      private var m_view:MovieClip;
      
      private var m_percent:int;
      
      private var m_tips2:TextField;
      
      private var m_curBar:MovieClip;
      
      private var m_totalBar:MovieClip;
      
      private var m_completed:Boolean = false;
      
      private var m_count:int;
      
      private var m_rect:Rectangle;
      
      private var m_row:int;
      
      private var m_curRow:int;
      
      private var m_spacing:Number = 14;
      
      private var m_favoritesBtn:SimpleButton;
      
      private var m_refreshBtn:SimpleButton;
      
      private var m_cleanCacheBtn:SimpleButton;
      
      private var m_tweenEnable:Boolean = true;
      
      private var m_tweenSprite:Sprite;
      
      private var tweenControl:BitmapTweenControl;
      
      private var m_outBar:MovieClip = null;
      
      public function LProgressBar()
      {
         super();
         this.init();
      }
      
      private function init() : void
      {
         this.initBg();
         this.initText();
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
      }
      
      private function initTween() : void
      {
         var _loc3_:MovieClip = null;
         if(!this.m_tweenEnable)
         {
            return;
         }
         var _loc1_:MovieClip = this.m_view["fla_subTween1"] as MovieClip;
         var _loc2_:MovieClip = this.m_view["fla_subTween2"] as MovieClip;
         _loc3_ = this.m_view["fla_subTween3"] as MovieClip;
         this.m_tweenSprite = new Sprite();
         var _loc4_:Number = this.m_view.getChildIndex(_loc2_);
         this.m_view.addChildAt(this.m_tweenSprite,_loc4_);
         var _loc5_:LoadingSubTween = new LoadingSubTween(_loc1_,this.m_tweenSprite);
         _loc5_.m_endCoefficient = 0.3;
         var _loc6_:LoadingSubTween = new LoadingSubTween(_loc2_,this.m_tweenSprite);
         _loc6_.m_endCoefficient = 0.5;
         var _loc7_:LoadingSubTween = new LoadingSubTween(_loc3_,this.m_tweenSprite);
         _loc7_.m_endCoefficient = 1;
         this.tweenControl = new BitmapTweenControl(this.m_tweenSprite);
         this.tweenControl.pushTweenContent(_loc5_);
         this.tweenControl.pushTweenContent(_loc6_);
         this.tweenControl.pushTweenContent(_loc7_);
         this.tweenControl.start();
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         var _loc2_:Object = null;
         removeEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         addEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         addEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveMe);
         for each(_loc2_ in this.allMc)
         {
            DisplayObjectUtils.playMovieClip(_loc2_);
         }
      }
      
      private function onRemoveMe(param1:Event) : void
      {
         var _loc2_:Object = null;
         removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
         removeEventListener(Event.REMOVED_FROM_STAGE,this.onRemoveMe);
         addEventListener(Event.ADDED_TO_STAGE,this.onAddedToStage);
         for each(_loc2_ in this.allMc)
         {
            DisplayObjectUtils.stopMovieClip(_loc2_);
         }
         if(!this.m_tweenEnable)
         {
            return;
         }
      }
      
      private function initBg() : void
      {
         this.m_view = new LoadingResource_BarView();
         addChild(this.m_view);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         ++this.m_count;
         if(this.m_count > 60)
         {
            this.m_count = 0;
            ++this.m_curRow;
            if(this.m_curRow >= this.m_row)
            {
               this.m_curRow = 1;
            }
            this.m_rect.y = this.m_spacing * this.m_curRow;
            this.m_tips2.scrollRect = this.m_rect;
            return;
         }
      }
      
      private function initText() : void
      {
         this.m_curBar = this.m_view["fla_mcProgress2"];
         this.m_totalBar = this.m_view["fla_mcProgress1"];
         this.m_favoritesBtn = this.m_view["fla_btnFavorites"];
         this.m_refreshBtn = this.m_view["fla_mcRefreshMe"];
         this.m_cleanCacheBtn = this.m_view["fla_btnCleanCache"];
         this.m_cleanCacheBtn.visible = false;
         this.m_curBar.gotoAndStop(1);
         this.m_totalBar.gotoAndStop(1);
         this.setPercent(0,0);
         this.allMc = new Vector.<Object>();
         this.allMc.push(this.m_favoritesBtn);
         this.allMc.push(this.m_view["fla_mcBg"]);
         this.m_rect = new Rectangle();
         this.m_rect.height = 16;
         this.m_rect.width = 476;
         this.m_curRow = 1;
         this.m_tips2 = this.m_view["fla_textTip"];
         this.m_tips2.mouseEnabled = false;
         this.m_spacing = this.m_tips2.textHeight / (this.m_tips2.numLines - 1);
         this.m_row = this.m_tips2.numLines - 1;
         this.m_tips2.scrollRect = this.m_rect;
         this.m_favoritesBtn.addEventListener(MouseEvent.CLICK,AdvertiseControl.onFavoritesBtnClick);
         this.m_refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefreshBtnClick);
      }
      
      private function onRefreshBtnClick(param1:MouseEvent) : void
      {
         AdvertiseControl.returnLogin();
      }
      
      private function onCleanUpCache(param1:MouseEvent) : void
      {
         UnicomRateCount.GetInstance().SendNetErrorLog(UnicomCode.LOADER_FILE_FAILURE,0,"玩家使用一键清缓存");
         CacheData.getInstance().localVersion = CacheData.getInstance().localVersion + 1;
      }
      
      public function registerOutProgress(param1:MovieClip) : void
      {
         this.m_outBar = param1;
         if(Boolean(this.m_outBar))
         {
            this.m_outBar.visible = true;
            this.m_outBar.gotoAndStop(1);
         }
      }
      
      public function setPercent(param1:int, param2:int = -1) : void
      {
         if(param2 == -1)
         {
            param2 = param1;
         }
         this.m_percent = param2;
         if(Boolean(this.m_outBar))
         {
            this.m_outBar["fla_textProgress"].text = this.m_percent.toString() + "%";
            this.m_outBar.gotoAndStop(this.m_percent);
            return;
         }
         if(Boolean(this.m_totalBar["fla_textPercent"]))
         {
            this.m_totalBar["fla_textPercent"].text = this.m_percent.toString() + "%";
            this.m_totalBar.gotoAndStop(this.m_percent);
         }
         if(Boolean(this.m_curBar["fla_textPercent"]))
         {
            this.m_curBar["fla_textPercent"].text = param1.toString() + "%";
            this.m_curBar.gotoAndStop(param1);
         }
      }
      
      public function hideBar(param1:int) : void
      {
         if(param1 == 1)
         {
            this.m_curBar.visible = false;
         }
         else
         {
            this.m_totalBar.visible = false;
         }
      }
      
      public function set text(param1:String) : void
      {
         if(Boolean(this.m_outBar))
         {
            this.m_outBar["fla_textProgress"].text = param1;
         }
         else
         {
            this.m_totalBar["fla_textPercent"].text = param1;
         }
      }
      
      public function clear() : void
      {
         this.setPercent(0,0);
      }
      
      public function destroy() : void
      {
         removeEventListener(Event.ENTER_FRAME,this.onEnterFrame);
      }
   }
}

