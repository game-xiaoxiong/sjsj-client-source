package func.soulSkin
{
   import cfg.Global;
   import control.RenderControl;
   import control.TimeManage;
   import control.data.DataActionControl;
   import data.GameData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSkinData;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import debuge.SoulSkillAnimationController;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.superEvolution.SuperEvolutionModule;
   import render.IRenderItem;
   import render.item.SceneEffect;
   import ui.newGuide.panel.GuideSkillItem;
   import ui.newGuide.panel.GuideSoulSkillAnimation;
   import uiComponent.grid.F_absGrid;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   
   public class SoulSkinInfoPreview
   {
      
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
      
      public function SoulSkinInfoPreview(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:F_absGrid = null;
         var _loc3_:String = null;
         m_skillVec = new Vector.<F_absGrid>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc3_ = "fla_preSkillItem" + _loc2_;
            _loc1_ = new F_absGrid(_loc2_,m_content[_loc3_]);
            _loc1_.moveable = false;
            m_skillVec.push(_loc1_);
            _loc1_.addEventListener("click",onSkillClick);
            _loc2_++;
         }
         m_container = m_content["fla_preContainer"];
         m_mcContainer = m_container["fla_mcContainer"];
         m_mcFootContainer = m_container["fla_mcFootContainer"];
         m_btnReplay = m_container["fla_btnReplay"];
         m_btnReplay.addEventListener("click",onReplayClick);
         nowPoint = m_mcContainer.x;
         m_showTip = m_content["fla_showTip"];
         m_showTip.visible = false;
      }
      
      private function playMovie(param1:int) : void
      {
         resetSkill(param1);
         onReplayClick();
      }
      
      private function resetSkill(param1:int) : void
      {
         var _loc2_:Vector.<GuideSkillItem> = new Vector.<GuideSkillItem>();
         SoulSkillAnimationController.instance.getSerialGuideSkillItemVec(param1,_loc2_);
         m_guideSoulSkillAnimation.setSkillVec(_loc2_);
      }
      
      private function onReplayClick(param1:MouseEvent = null) : void
      {
         if(m_guideSoulSkillAnimation)
         {
            m_guideSoulSkillAnimation.end();
            m_guideSoulSkillAnimation.resetPlayerData();
            m_guideSoulSkillAnimation.start();
         }
      }
      
      private function onSkillClick(param1:MouseEvent = null) : void
      {
         if(showSkill)
         {
            onSkillClickHandler(param1.target.gridID);
         }
      }
      
      public function previewSkin(param1:SoulSkinData) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SoulSlotData = null;
         cleanAnimation();
         if(SoulSkinControl.getInstance().checkGroupSoulSkin())
         {
            _loc3_ = SoulSkinControl.getInstance().getMallIndex();
         }
         else
         {
            _loc3_ = SoulSkinControl.getInstance().getPageIndex();
         }
         switch(_loc3_ - 1)
         {
            case 0:
               refreshByGroup(param1);
               resetSkillAnimation(_defaultSkill);
               break;
            case 1:
               _loc2_ = SoulModel.getInstance().curShowSoul;
               _soulId = _loc2_.ball.id;
               _suitId = getSuitIdBySoulId(_loc2_);
               setSkillList(getIds(_loc2_));
               onFoot();
               break;
            case 2:
               _soulId = SoulSkinModule.soulSpecialAct;
               _suitId = 0;
               refreshByGroup(null);
               onSpectialAct();
               break;
            case 5:
               cleanAnimation();
               break;
            case 6:
               onMask();
         }
      }
      
      public function previewSoulHalo(param1:int) : void
      {
         onPreviewSoulHalo(param1);
      }
      
      private function onPreviewSoulHalo(param1:int) : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onSoulHalo(param1);
      }
      
      public function previewSoulWater(param1:int, param2:int) : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onSoulWater(param1,param2);
      }
      
      private function resetSkillAnimation(param1:int = 0) : void
      {
         if(_suitId == 0 && _soulData.ball.iTraveler > 0)
         {
            _suitId = (_soulData.ball.iTraveler - 1) * 100;
         }
         if(m_guideSoulSkillAnimation)
         {
            m_guideSoulSkillAnimation.clear();
            m_guideSoulSkillAnimation.setSoulId(_soulId,_suitId);
            m_guideSoulSkillAnimation.resetMonster();
            resetSkill(param1);
         }
         else
         {
            m_guideSoulSkillAnimation = SoulSkillAnimationController.instance.getSoulSkillAnimation(_soulId,param1,0,0,0,_suitId);
            m_guideSoulSkillAnimation.skinPreview = true;
            m_guideSoulSkillAnimation.resetPlayerData();
            m_guideSoulSkillAnimation.addPoorMonster();
            m_mcContainer.addChild(m_guideSoulSkillAnimation);
         }
         m_guideSoulSkillAnimation.start();
      }
      
      private function cleanAnimation() : void
      {
         m_guideSoulSkillAnimation.clear();
         m_guideSoulSkillAnimation.removeMonster();
         m_guideSoulSkillAnimation.onWalk();
      }
      
      private function onSpectialAct() : void
      {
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
         var _loc2_:int = 0;
         if(!isFoot)
         {
            isFoot = true;
            _footLeft = SoulSkinModule.LeftFootResId;
            _footRight = SoulSkinModule.RightFootResId;
            m_guideSoulSkillAnimation.clear();
            m_guideSoulSkillAnimation.removeMonster();
            m_guideSoulSkillAnimation.setSoulId(_soulId,_suitId);
            m_guideSoulSkillAnimation.onWalk();
            _targetX = m_mcContainer.x + 200;
            _targetY = m_mcContainer.y;
            _loc1_ = Point.distance(new Point(this.m_mcContainer.x,this.m_mcContainer.y),new Point(_targetX,_targetY));
            _loc2_ = _loc1_ / 150;
            _footTime = _loc2_ * 1000;
            if(_footLeft && _footRight)
            {
               TimeManage.getInstance().add(250,showFoot);
            }
            TweenUtil.tweenTo(this.m_mcContainer,_loc2_,{
               "x":_targetX,
               "y":_targetY,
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
      
      private function onSkillClickHandler(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SkillData = _skillList[param1 - 1];
         var _loc2_:int = int(_loc3_.id);
         if(_loc3_.level == 0)
         {
            _loc2_ += 1;
         }
         _loc4_ = 0;
         while(_loc4_ < m_skillVec.length)
         {
            if(_loc4_ == param1 - 1)
            {
               m_skillVec[_loc4_].setSelectEffect();
            }
            else
            {
               m_skillVec[_loc4_].setUnSelectEffect();
            }
            _loc4_++;
         }
         playMovie(_loc2_);
      }
      
      public function refresh() : void
      {
         var _loc1_:SoulSlotData = null;
         var _loc2_:SoulSkinData = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:SoulSkinData = null;
         _loc1_ = null;
         _loc1_ = null;
         m_btnReplay.visible = false;
         m_showTip.visible = false;
         if(SoulSkinControl.getInstance().checkGroupSoulSkin())
         {
            switch(SoulSkinControl.getInstance().getMallIndex() - 1)
            {
               case 0:
                  m_btnReplay.visible = true;
                  refreshByGroup(SoulSkinModule.getInstance().getSelectSkinSoul());
                  resetSkillAnimation(_defaultSkill);
                  break;
               case 1:
                  _loc1_ = SoulModel.getInstance().curShowSoul;
                  _suitId = getSuitIdBySoulId(_loc1_);
                  _loc2_ = SoulSkinModule.getInstance().getSoulSkinByItem(_loc1_.ball.soulSkinItem);
                  if(!_loc2_)
                  {
                     _loc5_ = SoulSkinModule.getInstance().soulSkinList(_loc1_);
                     _loc2_ = _loc5_[0];
                  }
                  _soulId = _loc1_.ball.id;
                  setSkillList(getIds(_loc1_));
                  onStand();
                  break;
               case 2:
                  m_showTip.visible = true;
                  _soulId = SoulSkinModule.soulSpecialAct;
                  _suitId = getSuitIdBySoulId(null);
                  refreshByGroup(null);
                  onSpectialAct();
                  break;
               case 5:
                  cleanAnimation();
                  break;
               case 6:
                  onMask();
            }
         }
         else
         {
            _loc4_ = SoulSkinControl.getInstance().soulID;
            _soulData = SoulModel.getInstance().getSoul(_loc4_);
            _soulId = _soulData.itemId;
            switch(SoulSkinControl.getInstance().getPageIndex() - 1)
            {
               case 0:
                  m_btnReplay.visible = true;
                  if(_soulData)
                  {
                     setSkillList(getIds(_soulData));
                  }
                  _loc3_ = SoulSkinControl.getInstance().getDefaultSkinData();
                  if(_loc3_)
                  {
                     _suitId = _loc3_.suitId;
                     if(_suitId == 0)
                     {
                        _suitId = _soulData.ball.superEvolutionType;
                        if(_soulData.ball.awakeLevel != -1)
                        {
                           if(_soulData.ball.id == 10045)
                           {
                              _suitId = 10;
                           }
                        }
                     }
                     SoulSkinControl.getInstance().selectSkinItem = _loc3_.propId;
                  }
                  resetSkillAnimation(_defaultSkill);
                  break;
               case 1:
                  _loc1_ = SoulModel.getInstance().curShowSoul;
                  _soulId = _loc1_.ball.id;
                  _suitId = getSuitIdBySoulId(_loc1_);
                  setSkillList(getIds(_loc1_));
                  onStand();
                  break;
               case 2:
                  m_showTip.visible = true;
                  _loc1_ = SoulModel.getInstance().curShowSoul;
                  _suitId = getSuitIdBySoulId(_loc1_);
                  refreshByGroup(null);
                  if(SoulModel.getInstance().curShowSoul.ball.SpecialAct)
                  {
                     _soulId = SoulModel.getInstance().curShowSoul.ball.id;
                     onSpectialAct();
                  }
                  else
                  {
                     _soulId = _soulData.itemId;
                     onStand();
                  }
                  break;
               case 4:
                  _soulId = SoulModel.getInstance().curShowSoul.ball.id;
                  refreshByGroup(null);
                  onStand();
                  break;
               case 5:
                  cleanAnimation();
                  break;
               case 6:
                  onMask();
            }
         }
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
      
      public function refreshByGroup(param1:SoulSkinData) : void
      {
         var _loc2_:SoulSlotXmlData = null;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:SoulSlotData = null;
         var _loc5_:int = 0;
         if(param1)
         {
            _loc2_ = GameData.g_soulKeyBox.getValue(param1.soulId);
            _loc3_ = [];
            _soulId = _loc2_.itemId;
            _loc3_.push(_loc2_.talentSkills[1]);
            _loc4_ = 0;
            while(_loc4_ < _loc2_.activeSkills.length)
            {
               _loc3_.push(_loc2_.activeSkills[_loc4_]);
               _loc4_++;
            }
            _suitId = param1.suitId;
            if(!param1.suitId)
            {
               if(param1.soulId == 10045 || SuperEvolutionModule.getInstance().checkIsEvolutionSoul(param1.soulId))
               {
                  _loc6_ = SoulModel.getInstance().curShowSoul;
                  if(_loc6_.ball.superEvolutionType)
                  {
                     _suitId = _loc6_.ball.superEvolutionType;
                  }
                  if(_loc6_.ball.awakeLevel == 0)
                  {
                     _suitId = 10;
                  }
               }
            }
            setSkillList(_loc3_);
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < 6)
         {
            m_skillVec[_loc5_].addOrUpdateIcon(null);
            m_skillVec[_loc5_].enabled = false;
            showSkill = false;
            _loc5_++;
         }
      }
      
      private function setSkillList(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:SkillData = null;
         var _loc2_:int = 0;
         _skillList = [];
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc2_ = int(param1[_loc4_]);
            if(_loc4_ == 0)
            {
               _defaultSkill = 0;
            }
            _loc3_ = GameData.g_skillAll.getSkill(_loc2_);
            m_skillVec[_loc4_].addOrUpdateIcon(_loc3_,6,false);
            m_skillVec[_loc4_].enabled = true;
            showSkill = true;
            m_skillVec[_loc4_].setUnSelectEffect();
            _skillList.push(_loc3_);
            _loc4_++;
         }
      }
   }
}

