package data.boss.render
{
   import boss.SpriterMovieClip;
   import cfg.staticCFG;
   import control.TweenControl;
   import data.MonsterData;
   import data.boss.BossConfig;
   import data.boss.config.BigBossAction;
   import data.boss.config.BigBossPartInfo;
   import event.BigBossEvent;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import render.IRenderItem;
   
   public class BigBossPart extends Sprite implements IRenderItem
   {
      
      private var m_spriterMC:SpriterMovieClip;
      
      private var m_monInfo:BigBossPartInfo;
      
      private var m_monsterData:MonsterData;
      
      private var m_monAction:BigBossAction;
      
      private var m_status:int;
      
      private var m_hurtShape:Shape;
      
      public function BigBossPart()
      {
         super();
         initData();
      }
      
      public function getDefaultAction() : int
      {
         if(m_monInfo)
         {
            return m_monInfo.defaultAction;
         }
         return 0;
      }
      
      private function initData() : void
      {
         m_spriterMC = new SpriterMovieClip();
         this.addChild(m_spriterMC);
      }
      
      public function setPartInfo(param1:BigBossPartInfo, param2:MonsterData) : void
      {
         m_monInfo = param1;
         m_monsterData = param2;
         m_spriterMC.reset(BossConfig.getInstance().getSpriterSet(param1.xmlName),param1.entityId,param1.filterPart);
         m_spriterMC.addEventListener("AnimationEnd",onAnimationEnd);
         this.playAction(m_monInfo.defaultAction,1);
      }
      
      public function playAction(param1:int, param2:int) : void
      {
         TweenControl.getInstance().addTween(this);
         m_status = param2;
         changeAction(param1);
      }
      
      public function changeAction(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:BigBossAction = BossConfig.getInstance().getAction(param1);
         if(!_loc3_ || _loc3_.monId != m_monInfo.monId)
         {
            return;
         }
         m_monAction = _loc3_;
         this.x = _loc3_.positionX;
         this.y = _loc3_.positionY;
         m_spriterMC.transform.matrix = getRotateMatrix(0,0,0,_loc3_.scaleX,_loc3_.scaleY,_loc3_.offsetX,_loc3_.offsetY);
         if(param2)
         {
            TweenControl.getInstance().removeTween(this);
            m_spriterMC.startShowPeriod(m_monAction.animationId,m_monAction.beginTime,m_monAction.skillPlaySpeed);
         }
         else
         {
            m_spriterMC.startShowPeriod(m_monAction.animationId,m_monAction.beginTime,m_monAction.defaultPlaySpeed);
         }
         m_monsterData.x = _loc3_.positionX;
         m_monsterData.y = _loc3_.positionY;
         m_monsterData.xRange = _loc3_.rangX;
         m_monsterData.yRange = _loc3_.rangY;
         if(staticCFG.isShowHurtArea == 2)
         {
            if(m_hurtShape == null)
            {
               m_hurtShape = new Shape();
               this.addChild(m_hurtShape);
            }
            m_hurtShape.graphics.clear();
            m_hurtShape.graphics.lineStyle(1,16777215,0.5);
            m_hurtShape.graphics.beginFill(0);
            if(m_monsterData.xRange > 0 && m_monsterData.yRange > 0)
            {
               m_hurtShape.graphics.drawRect(-m_monsterData.xRange / 2,-m_monsterData.yRange / 2,m_monsterData.xRange,m_monsterData.yRange);
            }
            else
            {
               m_hurtShape.graphics.drawCircle(0,0,5);
            }
            m_hurtShape.graphics.endFill();
         }
         else if(staticCFG.isShowHurtArea == 1)
         {
            if(m_hurtShape)
            {
               m_hurtShape.graphics.clear();
            }
         }
      }
      
      private function getRotateMatrix(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number, param6:Number, param7:Number) : Matrix
      {
         var _loc8_:Matrix = new Matrix();
         _loc8_.identity();
         _loc8_.translate(-param2,-param3);
         _loc8_.scale(param4,param5);
         _loc8_.rotate(-param1);
         _loc8_.translate(param6,param7);
         return _loc8_;
      }
      
      private function onAnimationEnd(param1:Event) : void
      {
         this.actionEnd();
      }
      
      private function actionEnd() : void
      {
         switch(m_status)
         {
            case 0:
               this.playAction(m_monInfo.defaultAction,1);
               break;
            case 3:
               this.dispatchEvent(new BigBossEvent("BossPartDead"));
               break;
            case 4:
               TweenControl.getInstance().removeTween(this);
               break;
            default:
               this.playAction(m_monInfo.defaultAction,1);
               this.dispatchEvent(new BigBossEvent("AnimationEnd"));
         }
      }
      
      public function showAttacked() : void
      {
         m_spriterMC.showAttacked();
      }
      
      public function refresh(param1:int) : void
      {
         m_spriterMC.refresh(param1);
      }
      
      public function refreshFilter(param1:int) : void
      {
         m_spriterMC.refreshFilter(param1);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function destroy() : void
      {
         TweenControl.getInstance().removeTween(this);
      }
      
      public function addEffect(param1:int, param2:int, param3:int, param4:String = "ACT_buff", param5:int = -1) : void
      {
      }
      
      public function removeEffect(param1:int) : void
      {
      }
      
      public function get self() : DisplayObjectContainer
      {
         return this;
      }
      
      public function set h(param1:Number) : void
      {
      }
      
      public function get h() : Number
      {
         return 0;
      }
      
      public function regetBitmapData() : void
      {
         m_spriterMC.regetBitmapData();
      }
   }
}

