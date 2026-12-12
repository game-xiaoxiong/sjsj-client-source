package newFunc.skinActivity
{
   import cfg.Global;
   import control.RenderControl;
   import control.TimeManage;
   import control.data.DataActionControl;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import debuge.SoulSkillAnimationController;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.text.TextField;
   import func.soulSkin.SoulSkinModule;
   import render.IRenderItem;
   import render.item.SceneEffect;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import uiComponent.grid.F_absGrid;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   
   public class SkinActivityPagePreview
   {
      
      private var m_index:int;
      
      private var m_content:MovieClip;
      
      private var m_skillVec:Vector.<F_absGrid>;
      
      private var m_type:int;
      
      private var m_selectSlotId:int = -1;
      
      private var _skillList:Array = [];
      
      private var _suitId:int = 0;
      
      private var m_container:MovieClip;
      
      private var m_mcContainer:MovieClip;
      
      private var m_mcFootContainer:MovieClip;
      
      private var m_guideSoulSkillAnimation:GuideSoulSkillAnimation;
      
      private var m_btnReplay:SimpleButton;
      
      private var _soulData:SoulSlotData;
      
      private var _defaultSkill:int;
      
      private var _soulId:int;
      
      private var nowPoint:int;
      
      private var isFoot:Boolean = false;
      
      private var showSkill:Boolean = false;
      
      private var m_showTip:TextField;
      
      private var _targetX:int;
      
      private var _targetY:int;
      
      private var showLeftFoot:Boolean = true;
      
      private var _footTime:int = 0;
      
      private var _footLeft:int;
      
      private var _footRight:int;
      
      public function SkinActivityPagePreview(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcContainer = m_content["fla_mcContainer"];
         m_mcContainer.x += 240;
         m_mcContainer.y += 150;
         m_mcFootContainer = m_content["fla_mcFootContainer"];
         m_mcFootContainer.x = m_mcFootContainer.x;
         m_mcFootContainer.y += 10;
         nowPoint = m_mcContainer.x;
      }
      
      public function selectItem(param1:int) : void
      {
         m_index = param1;
      }
      
      public function previewSkin(param1:SoulSkinData) : void
      {
         switch(m_index - 2)
         {
            case 0:
               onFoot();
               break;
            case 1:
               onSpectialAct();
         }
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         onPreviewSoulHalo(param1);
      }
      
      public function onPreviewSoulHalo(param1:int) : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onSoulHalo(param1);
      }
      
      public function refresh() : void
      {
         onStand();
      }
      
      private function getSuitIdBySoulId(param1:SoulSlotData) : int
      {
         var _loc2_:Array = null;
         _suitId = 0;
         if(param1)
         {
            _skinData = SoulSkinModule.getInstance().getSoulSkinByItem(param1.ball.soulSkinItem);
            if(!_skinData)
            {
               _loc2_ = SoulSkinModule.getInstance().soulSkinList(param1);
               _skinData = _loc2_[0];
            }
            if(_skinData)
            {
               _suitId = _skinData.suitId;
               if(_suitId == 0)
               {
                  _suitId = param1.ball.superEvolutionType;
                  if(param1.ball.awakeLevel != -1)
                  {
                     if(param1.ball.id == 10045)
                     {
                        _suitId = 10;
                     }
                  }
               }
            }
         }
         return _suitId;
      }
      
      public function resetSkillAnimation(param1:int = 0) : void
      {
         _soulData = SoulModel.getInstance().curShowSoul;
         _soulId = _soulData.ball.id;
         _suitId = getSuitIdBySoulId(_soulData);
         if(_suitId == 0 && _soulData.ball.iTraveler > 0)
         {
            _suitId = (_soulData.ball.iTraveler - 1) * 100;
         }
         if(m_guideSoulSkillAnimation)
         {
            m_guideSoulSkillAnimation.clear();
            m_guideSoulSkillAnimation.setSoulId(_soulId,_suitId);
         }
         else
         {
            m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(_soulId,param1,0,0,0,_suitId);
            m_guideSoulSkillAnimation.skinPreview = true;
            m_guideSoulSkillAnimation.resetPlayerData();
            m_mcContainer.addChild(m_guideSoulSkillAnimation);
         }
      }
      
      public function resetSkillAnimation1(param1:SkinActivityData) : void
      {
         if(param1 != null)
         {
            if(m_guideSoulSkillAnimation)
            {
               m_guideSoulSkillAnimation.setSoulId(param1.soulId,param1.suitId);
               m_guideSoulSkillAnimation.resetPlayerData();
            }
            else
            {
               m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(param1.soulId,param1.skillId,0,0,0,param1.suitId);
               m_guideSoulSkillAnimation.resetPlayerData();
               m_mcContainer.addChild(m_guideSoulSkillAnimation);
            }
            m_guideSoulSkillAnimation.onStand();
         }
      }
      
      private function cleanAnimation() : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onWalk();
      }
      
      private function onSpectialAct() : void
      {
         _soulId = SoulSkinModule.soulSpecialAct;
         _suitId = 0;
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.setSoulId(_soulId,_suitId);
         m_guideSoulSkillAnimation.onSpectialAct(SoulSkinModule.actId);
      }
      
      private function onMask() : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.onMask();
      }
      
      private function onStand() : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.setSoulId(_soulId,_suitId);
         m_guideSoulSkillAnimation.onStand();
      }
      
      private function onFoot() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Number = NaN;
         if(!isFoot)
         {
            isFoot = true;
            _footLeft = SoulSkinModule.LeftFootResId;
            _footRight = SoulSkinModule.RightFootResId;
            m_guideSoulSkillAnimation.onWalk();
            _targetX = m_mcContainer.x + 250;
            _loc1_ = 250;
            _loc2_ = _loc1_ / 150;
            _footTime = _loc2_ * 1000;
            if(_footLeft && _footRight)
            {
               TimeManage.getInstance().add(250,showFoot);
            }
            TweenUtil.tweenTo(this.m_mcContainer,_loc2_,{
               "x":_targetX,
               "onComplete":onAvatarWalkComplete
            });
         }
      }
      
      private function showFoot() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IRenderItem = null;
         _footTime -= 250;
         if(_footTime >= 0)
         {
            _loc2_ = 0;
            if(showLeftFoot)
            {
               _loc2_ = _footLeft;
            }
            else
            {
               _loc2_ = _footRight;
            }
            showLeftFoot = !showLeftFoot;
            _loc1_ = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),_loc2_);
            RenderControl.getInstance().addItem(_loc1_);
            _loc1_.addEventListener("complete",onEffectPlayComplete);
            _loc1_.x = m_mcContainer.x + SoulSkinModule.footPointX;
            _loc1_.y = m_mcContainer.y + 12;
            m_mcFootContainer.addChild(_loc1_);
            TimeManage.getInstance().add(250,showFoot);
         }
         else
         {
            TimeManage.getInstance().remove(showFoot);
         }
      }
      
      private function onEffectPlayComplete(param1:Event) : void
      {
         var _loc2_:IRenderItem = param1.target as IRenderItem;
         _loc2_.removeEventListener("complete",this.onEffectPlayComplete);
         RenderControl.getInstance().removeItem(_loc2_);
         m_mcFootContainer.removeChild(_loc2_);
         DisplayTool.removeFromStage(_loc2_ as DisplayObject);
         _loc2_.destroy();
      }
      
      private function hideOtherUI() : void
      {
         m_guideSoulSkillAnimation.onFoot(m_mcContainer);
      }
      
      private function onAvatarWalkComplete(param1:*) : void
      {
         m_guideSoulSkillAnimation.onStand();
         TimeManage.getInstance().remove(showFoot);
         m_mcContainer.x = nowPoint;
         isFoot = false;
      }
      
      private function getIds(param1:SoulSlotData) : Array
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = [];
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            if(_loc4_ == 1)
            {
               _loc2_ = int(param1.ball.soulBallSkillArr[1]);
            }
            else
            {
               _loc2_ = int(param1.ball.soulBallActiveSkill[_loc4_ - 2]);
            }
            _loc3_.push(_loc2_);
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

