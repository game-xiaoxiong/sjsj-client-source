package ui.soul.soulInfo.weaponAwake
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropFitData;
   import data.skill.SkillData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.soulAttrCalculater.OperateUnit;
   import data.weaponSystem.WeaponStarUpConfigData;
   import data.weaponSystem.WeaponStarUpConfigDataItem;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import func.awakeWeaponSystem.WeaponSystemControl;
   import func.superEvolution.OneEvolution;
   import func.superEvolution.SuperEvolutionCFG;
   import func.superEvolution.SuperEvolutionModule;
   import ui.commonComponent.CommonFilterPack;
   import ui.commonComponent.CommonProgressBar;
   import ui.commonComponent.CommonShakeMc;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   import utils.ConfigUtil;
   import utils.DisplayObjectUtils;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class SoulWeaponPanel extends CommonSubUI
   {
      
      private var m_progressVec:Vector.<CommonProgressBar>;
      
      private var m_mcWeaponType:MovieClip;
      
      private var m_txtWeaponName:F_label;
      
      private var m_starGroup:AwakeStarGroup;
      
      private var m_attrBallGroup:AttrBallGridGroup;
      
      private var m_curSoulSlotData:SoulSlotData;
      
      private var m_btnPutIn:SimpleButton;
      
      private var m_btnBackPack:SimpleButton;
      
      private var m_btnPreSkill:SimpleButton;
      
      private var m_mcWeaponHolder:MovieClip;
      
      private var m_weaponShake:CommonShakeMc;
      
      private var m_resetBitmap:ResetBitmap;
      
      private var m_mcFull:MovieClip;
      
      private var m_mcStarUpEffect:MovieClip;
      
      private var m_mcStarFullEffect:MovieClip;
      
      private var m_mcStarFullEffect1:MovieClip;
      
      private var m_mcStarFullEffect2:MovieClip;
      
      private var m_transformWeapon:CommonFilterPack;
      
      private var m_mcForMouseShake:MovieClip;
      
      private var m_btnClose:SimpleButton;
      
      private var m_kGrid:F_absGrid;
      
      private var m_skillData:SkillData;
      
      public function SoulWeaponPanel(param1:DisplayObjectContainer, param2:UIComponent)
      {
         super(param1,param2,0);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         var _loc2_:CommonProgressBar = null;
         var _loc3_:int = 0;
         super.abs_initChildrenName();
         m_starGroup = new AwakeStarGroup();
         m_mcForMouseShake = m_content["fla_mcForShake"];
         m_attrBallGroup = new AttrBallGridGroup();
         m_progressVec = new Vector.<CommonProgressBar>();
         m_mcWeaponType = m_content["fla_mcWeaponType"];
         m_mcWeaponType.stop();
         m_mcWeaponHolder = m_content["fla_mcWeaponHolder"];
         m_resetBitmap = new ResetBitmap();
         m_resetBitmap.addEventListener("IconComplete",onUpdateShake);
         m_mcWeaponHolder.addChild(m_resetBitmap);
         m_mcStarUpEffect = m_content["fla_mcStarUpEffect"];
         m_mcStarUpEffect.stop();
         m_mcStarUpEffect.visible = false;
         m_mcStarFullEffect1 = m_content["fla_mcStarFull"];
         DisplayObjectUtils.stopMovieClip(m_mcStarFullEffect1);
         m_mcStarFullEffect1.visible = false;
         m_mcStarFullEffect2 = m_content["fla_mcStarFull1"];
         DisplayObjectUtils.stopMovieClip(m_mcStarFullEffect2);
         m_mcStarFullEffect2.visible = false;
         m_btnClose = m_content["fla_btnClose"];
         m_weaponShake = new CommonShakeMc(m_mcWeaponHolder);
         m_mcForMouseShake.addEventListener("mouseOver",onWeaponOver);
         m_mcForMouseShake.addEventListener("mouseOut",onWeaponOut);
         m_btnClose.addEventListener("click",onBtnCloseClicked);
         m_kGrid = new F_absGrid(1,m_content["fla_mcSkill"]);
         m_mcFull = m_content["fla_mcFull"];
         m_mcFull.visible = false;
         m_txtWeaponName = new F_label(m_content["fla_txtWeaponName"]);
         m_btnPutIn = m_content["fla_btnPutIn"];
         m_btnBackPack = m_content["fla_btnMaterial"];
         m_btnBackPack.addEventListener("click",onBackPackClick);
         m_btnPutIn.addEventListener("click",onPutInClick);
         m_btnPreSkill = m_content["fla_btnSkillPre"];
         m_btnPreSkill.addEventListener("click",onPreSkillClick);
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            _loc2_ = new CommonProgressBar(m_content["fla_mcProgress" + _loc1_],null,_loc1_);
            _loc2_.initProgressBar(-142,0);
            m_progressVec.push(_loc2_);
            m_attrBallGroup.push(new AttrBallGrid(m_content["fla_grid" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_attrBallGroup.addEventListener("ACTIVE_ONE",onActiveOne);
         m_attrBallGroup.addEventListener("CLICK_ONE",onClickOne);
         _loc3_ = 1;
         while(_loc3_ <= 5)
         {
            m_starGroup.push(m_content["fla_mcStar" + _loc3_]);
            _loc3_++;
         }
         m_transformWeapon = new CommonFilterPack(m_mcWeaponHolder);
         m_mcWeaponHolder.mouseChildren = false;
         m_mcWeaponHolder.mouseEnabled = false;
         resetAfterLoad();
         WeaponSystemControl.getInstance().open();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "SoulInfoSubPanel";
         m_className = "SoulInfoSubPanel_Weapon";
      }
      
      private function onWeaponOut(param1:MouseEvent) : void
      {
         m_weaponShake.stopShake();
      }
      
      private function onWeaponOver(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         if(m_curSoulSlotData && m_curSoulSlotData.ball)
         {
            _loc2_ = (6 - m_curSoulSlotData.ball.awakeLevel) * 200;
            m_weaponShake.startShake(_loc2_);
         }
      }
      
      private function onBtnCloseClicked(param1:MouseEvent) : void
      {
         this.visible = false;
      }
      
      private function onClickOne(param1:Event) : void
      {
         onPutInClick();
      }
      
      private function onBackPackClick(param1:MouseEvent) : void
      {
         WeaponSystemControl.getInstance().openBackPanel();
      }
      
      private function onPutInClick(param1:MouseEvent = null) : void
      {
         if(WeaponSystemControl.getInstance().checkIsPutIn(m_curSoulSlotData,m_attrBallGroup.activeIndex + 1))
         {
            PromptControl.getInstance().autoDestroyText("已镶嵌");
            return;
         }
         if(m_curSoulSlotData.ball.awakeLevel >= 5)
         {
            return;
         }
         WeaponSystemControl.getInstance().openMaterialInfoPanel(m_attrBallGroup.activeProp,m_attrBallGroup.activeIndex);
      }
      
      private function onActiveOne(param1:Event) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         if(m_curSoulSlotData.ball.awakeLevel >= 5)
         {
            return;
         }
         var _loc4_:Vector.<OperateUnit> = new Vector.<OperateUnit>();
         if(m_curSoulSlotData == null || m_curSoulSlotData.ball == null)
         {
            return;
         }
         var _loc7_:int = m_curSoulSlotData.ball.awakeLevel + 1;
         if(_loc7_ > 5)
         {
            _loc7_ = 5;
         }
         var _loc3_:WeaponStarUpConfigDataItem = WeaponStarUpConfigData.getInstance().getDataByStarLevel(m_curSoulSlotData.itemId,_loc7_);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc10_:PropFitData = _loc3_.upRuleVec[m_attrBallGroup.activeIndex] as PropFitData;
         if(_loc10_ == null)
         {
            return;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc10_.descString.length)
         {
            _loc4_.push(ConfigUtil.analyseSubAttrOperate(_loc10_.descString[_loc8_]));
            _loc8_++;
         }
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            if(_loc4_[_loc9_].op == 0)
            {
               if(_loc4_[_loc9_].attr == 2)
               {
                  _loc5_ = int(_loc4_[_loc9_].value);
               }
               else if(_loc4_[_loc9_].attr == 4)
               {
                  _loc2_ = int(_loc4_[_loc9_].value);
               }
               else if(_loc4_[_loc9_].attr == 7)
               {
                  _loc6_ = int(_loc4_[_loc9_].value);
               }
            }
            _loc9_++;
         }
         if(m_curSoulSlotData.ball.awakeBallList[m_attrBallGroup.activeIndex + 1] != null && m_curSoulSlotData.ball.awakeBallList[m_attrBallGroup.activeIndex + 1] != 0)
         {
            m_progressVec[0].startExtraTo(0);
            m_progressVec[1].startExtraTo(0);
            m_progressVec[2].startExtraTo(0);
         }
         else
         {
            m_progressVec[0].startExtraTo(_loc5_);
            m_progressVec[1].startExtraTo(_loc6_);
            m_progressVec[2].startExtraTo(_loc2_);
         }
      }
      
      public function startStarFullMovie() : void
      {
         if(m_weaponShake)
         {
            m_weaponShake.visible = false;
         }
         var _loc1_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(m_curSoulSlotData.itemId);
         if(_loc1_.awakeMode == 1)
         {
            m_mcStarFullEffect = m_mcStarFullEffect1;
         }
         else
         {
            m_mcStarFullEffect = m_mcStarFullEffect2;
         }
         if(_loc1_.awakeType == 4 && m_curSoulSlotData.ball.superEvolutionType == 0)
         {
            m_mcStarFullEffect.visible = false;
         }
         else
         {
            m_mcStarFullEffect.visible = true;
         }
         m_mcStarFullEffect.addEventListener("enterFrame",onStarFullFrame);
         DisplayObjectUtils.playMovieClip(m_mcStarFullEffect);
      }
      
      private function onWeaponLightEnd2(param1:*) : void
      {
         TweenUtil.tweenTo(m_transformWeapon,1.2,{
            "brightness":0,
            "onComplete":startSuperShake
         });
      }
      
      private function startSuperShake(param1:*) : void
      {
         m_mcForMouseShake.removeEventListener("mouseOver",onWeaponOver);
         m_mcForMouseShake.removeEventListener("mouseOut",onWeaponOut);
         m_weaponShake.visible = true;
         m_weaponShake.startShake(0);
      }
      
      private function onStarFullFrame(param1:Event) : void
      {
         if(m_mcStarFullEffect.currentFrame == m_mcStarFullEffect.totalFrames)
         {
            DisplayObjectUtils.stopMovieClip(m_mcStarFullEffect);
            m_mcStarFullEffect.visible = false;
         }
      }
      
      private function onFullMovieEnd() : void
      {
      }
      
      private function onChangeLayer(param1:*) : void
      {
         m_content.swapChildren(m_mcWeaponHolder,m_mcStarFullEffect);
         TweenUtil.tweenTo(m_mcStarFullEffect,2,{
            "scaleX":0.7,
            "scaleY":0.7,
            "onComplete":onStarFullEnd
         });
         TweenUtil.tweenTo(m_transformWeapon,1,{
            "delay":0.2,
            "brightness":255,
            "onComplete":onWeaponLightEnd
         });
      }
      
      private function onWeaponLightEnd(param1:*) : void
      {
         TweenUtil.tweenTo(m_transformWeapon,1,{
            "delay":0.2,
            "brightness":0
         });
         m_weaponShake.visible = true;
      }
      
      private function onStarFullEnd(param1:*) : void
      {
         m_content.swapChildren(m_mcWeaponHolder,m_mcStarFullEffect);
         DisplayObjectUtils.stopMovieClip(m_mcStarFullEffect);
         m_mcStarFullEffect.alpha = 1;
         m_mcStarFullEffect.scaleX = 1;
         m_mcStarFullEffect.scaleY = 1;
         m_mcStarFullEffect.visible = false;
      }
      
      public function startStarUpMovie() : void
      {
         m_mcStarUpEffect.alpha = 0;
         m_mcStarUpEffect.visible = true;
         m_mcStarUpEffect.gotoAndPlay(1);
         TweenUtil.tweenTo(m_mcStarUpEffect,0.5,{
            "alpha":1,
            "onComplete":starUpDisappear
         },0.8);
      }
      
      private function starUpDisappear(param1:*) : void
      {
         TweenUtil.tweenTo(m_mcStarUpEffect,0.5,{
            "alpha":0,
            "onComplete":starUpEnd
         });
      }
      
      private function starUpEnd(param1:*) : void
      {
         m_mcStarUpEffect.visible = false;
         m_mcStarUpEffect.stop();
      }
      
      public function update(param1:SoulSlotData) : void
      {
         var _loc5_:SuperEvolutionCFG = null;
         var _loc8_:OneEvolution = null;
         var _loc6_:int = 0;
         var _loc13_:int = 0;
         if(m_starGroup == null)
         {
            return;
         }
         var _loc10_:Array = ["ATK","HIT","CRIT"];
         m_curSoulSlotData = param1;
         m_skillData = null;
         var _loc7_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(param1.itemId);
         var _loc9_:Boolean = true;
         if(_loc7_ && (_loc7_.awakeMode == 2 || _loc7_.awakeType == 4))
         {
            _loc9_ = false;
            if(_loc7_.awakeType == 4)
            {
               _loc5_ = SuperEvolutionModule.getInstance().getCFGByID(param1.itemId);
               _loc8_ = _loc5_.getEvolutionByIndex(param1.ball.superEvolutionType);
               if(_loc8_ && _loc8_.awakeSkill && _loc8_.awakeSkill.length > 0)
               {
                  m_skillData = GameData.g_skillAll.getSkill(_loc8_.awakeSkill[0]);
               }
            }
            else
            {
               m_skillData = GameData.g_skillAll.getSkill(_loc7_.awakeSkill);
            }
            m_kGrid.addOrUpdateIcon(m_skillData,6);
         }
         m_btnPreSkill.visible = _loc9_;
         m_kGrid.visible = _loc9_;
         if(_loc9_ && _loc7_ && _loc7_.awakeMode == 1)
         {
            m_skillData = GameData.g_skillAll.getSkill(20210601);
            m_kGrid.addOrUpdateIcon(m_skillData,6);
         }
         if(!_loc9_)
         {
            m_kGrid.visible = m_skillData != null;
         }
         if(checkNeedForceStarUp(m_curSoulSlotData))
         {
            WeaponSystemControl.getInstance().requestForceStarup(m_curSoulSlotData.slotId);
         }
         if(param1.ball.awakeLevel < 0)
         {
            param1.ball.awakeLevel = 0;
         }
         updateWeapon();
         m_starGroup.updateStarNum(param1.ball.awakeLevel);
         m_kGrid.content.filters = null;
         if(param1.ball.awakeLevel >= 5)
         {
            m_btnPutIn.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnPutIn.removeEventListener("click",onPutInClick);
            m_mcFull.visible = true;
         }
         else
         {
            m_kGrid.content.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnPutIn.filters = [];
            m_mcFull.visible = false;
            m_btnPutIn.addEventListener("click",onPutInClick);
         }
         var _loc12_:int = int(param1.ball.awakeLevel);
         if(_loc12_ > 5)
         {
            _loc12_ = 5;
         }
         var _loc3_:Dictionary = WeaponStarUpConfigData.getInstance().calTotalAttr(param1.itemId,_loc12_,param1.ball.awakeBallList);
         var _loc4_:Dictionary = WeaponStarUpConfigData.getInstance().calTotalAttr(param1.itemId,5);
         _loc6_ = 0;
         while(_loc6_ < _loc10_.length)
         {
            _loc13_ = int(_loc4_[_loc10_[_loc6_]]);
            m_progressVec[_loc6_].startTweenTo(_loc3_[_loc10_[_loc6_]],80);
            _loc6_++;
         }
         var _loc2_:String = DataSoulAvatarControl.getInstance().getWeaponAvatar(m_curSoulSlotData.ball.avatarResId);
         var _loc11_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(m_curSoulSlotData.ball.avatarResId);
         if(_loc2_ == "")
         {
            m_resetBitmap.bitmapData = null;
         }
         else
         {
            m_resetBitmap.x = _loc11_.weaponX;
            m_resetBitmap.y = _loc11_.weaponY;
            m_resetBitmap.getBitmapDataByStr(_loc2_);
         }
         updateAttrProgressBar();
      }
      
      private function checkNeedForceStarUp(param1:SoulSlotData) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1.ball.awakeLevel >= 0 && param1.ball.awakeLevel < 5)
         {
            if(param1.ball.awakeBallList)
            {
               _loc3_ = 1;
               while(_loc3_ <= 3)
               {
                  if(param1.ball.awakeBallList[_loc3_] && param1.ball.awakeBallList[_loc3_] != 0)
                  {
                     _loc2_++;
                  }
                  _loc3_++;
               }
            }
         }
         if(_loc2_ >= 3)
         {
            return true;
         }
         return false;
      }
      
      private function updateWeapon() : void
      {
         if(m_mcWeaponType == null)
         {
            return;
         }
         var _loc1_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(m_curSoulSlotData.ball.avatarResId);
         if(_loc1_.weaponType > 0)
         {
            m_mcWeaponType.gotoAndStop(_loc1_.weaponType);
         }
         else
         {
            m_mcWeaponType.stop();
         }
         m_txtWeaponName.text = (GameData.g_soulKeyBox.getValue(m_curSoulSlotData.itemId) as SoulSlotXmlData).weaponKind;
      }
      
      private function updateAttrProgressBar() : void
      {
         m_attrBallGroup.update(m_curSoulSlotData);
      }
      
      private function onPreSkillClick(param1:MouseEvent) : void
      {
         WeaponSystemControl.getInstance().openSkillPrePanel();
      }
      
      private function onUpdateShake(param1:Event) : void
      {
         m_weaponShake.update(m_resetBitmap.x,m_resetBitmap.y);
      }
   }
}

