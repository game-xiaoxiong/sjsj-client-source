package control.mouse.icon
{
   import cfg.Global;
   import cfg.constCFG;
   import common.DefineIk;
   import control.data.DataSkillControl;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import control.mouse.IMInteractive;
   import control.tip.ITipControl;
   import control.tip.ITipable;
   import data.AbsIconData;
   import data.ActionData;
   import data.GameData;
   import data.equip.IconActDataControl;
   import data.medal.MedalItemData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.propData.WeaponGhostData;
   import data.skill.SkillData;
   import data.soul.SoulSlotXmlData;
   import event.CellWrapperEvent;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import flash.text.TextFormatAlign;
   import render.cell.CellGraphicsWrapper;
   import render.cell.ICell;
   import ui.base.UIFactory;
   import uiComponent.tip.weaponSoulTipsData;
   import utils.DataUtils;
   
   public class AbsIcon extends Sprite implements IMInteractive, IResetResource, ITipable
   {
      
      protected var m_enabled:Boolean = true;
      
      protected var m_icon:Bitmap;
      
      protected var m_AnimationIcon:ICell;
      
      protected var m_qualityEff:Bitmap;
      
      protected var m_mcQualityEff:MovieClip;
      
      protected var m_lockEff:Bitmap;
      
      protected var m_text:TextField;
      
      private var m_ITip:ITipControl;
      
      protected var m_data:AbsIconData;
      
      private var m_forceTip:String = "";
      
      protected var m_tipType:int = 0;
      
      protected var m_showQualityEff:Boolean = true;
      
      private var m_textFormat:TextFormat;
      
      public function AbsIcon(param1:AbsIconData, param2:ITipControl)
      {
         super();
         mouseChildren = false;
         this.m_ITip = param2;
         this.init();
         this.update(param1);
         addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOverHandler);
         addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOutHandler);
         addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      public function set showQualityEff(param1:Boolean) : void
      {
         this.m_showQualityEff = param1;
         if(Boolean(this.m_qualityEff) && this.m_showQualityEff == false)
         {
            this.m_qualityEff.visible = false;
         }
         if(Boolean(this.m_mcQualityEff) && this.m_showQualityEff == false)
         {
            this.m_mcQualityEff.stop();
            this.m_mcQualityEff.visible = false;
         }
      }
      
      public function set tipType(param1:int) : void
      {
         this.m_tipType = param1;
      }
      
      public function StopQualityMovie() : void
      {
         if(Boolean(this.m_mcQualityEff))
         {
            this.m_mcQualityEff.stop();
         }
      }
      
      protected function onMouseOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:SkillData = null;
         var _loc3_:SkillData = null;
         if(this.m_data is SkillData)
         {
            _loc2_ = GameData.g_skillAll.getSkill(SkillData(this.m_data).id);
            if(_loc2_.onlyUseInNormal)
            {
               _loc3_ = DataSkillControl.getShapeChangedSkillOfLearn(_loc2_.learnItem);
               if(_loc2_.id == 21340601 || _loc2_.id == 21340602)
               {
                  this.m_ITip.showDoubleTip(this,null);
               }
               else
               {
                  this.m_ITip.showDoubleTip(this,_loc3_);
               }
               return;
            }
            if(_loc2_.onlyUseInShapeChanged)
            {
               _loc3_ = DataSkillControl.getNormalSkillOfLearn(_loc2_.learnItem);
               this.m_ITip.showDoubleTip(this,_loc3_);
               return;
            }
         }
         this.m_ITip.showTip(this);
      }
      
      protected function onMouseOutHandler(param1:MouseEvent) : void
      {
         this.m_ITip.hideTip();
      }
      
      protected function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.m_ITip.hideTip();
      }
      
      private function init() : void
      {
         this.m_textFormat = new TextFormat("宋体",12,16777215,false);
         this.m_textFormat.align = TextFormatAlign.RIGHT;
         this.m_text = UIFactory.mkTmpText(0,0,false);
         this.m_text.width = 36;
         this.m_text.height = 20;
         this.m_text.wordWrap = false;
         this.m_text.autoSize = TextFieldAutoSize.RIGHT;
         this.m_text.defaultTextFormat = this.m_textFormat;
         this.m_text.x = 0;
         this.m_text.y = 18;
         addChild(this.m_text);
      }
      
      public function update(param1:AbsIconData) : void
      {
         if(!param1)
         {
            return;
         }
         this.m_data = param1;
         if(this.m_data.actId == 0)
         {
            this.updateIcon(this.m_data.icon);
         }
         else
         {
            this.updateAnimation(this.m_data.actId);
         }
         this.updateQuality();
         this.updateLock();
         this.setDefaultIconText();
         this.m_ITip.updateTip(this);
      }
      
      private function updateLock() : void
      {
         if(Boolean(this.m_data) && Boolean(this.m_data is PropBaseData) && ((this.m_data as PropBaseData).lockState == 2 || (this.m_data as PropBaseData).lockState2 > 0 || (this.m_data as PropBaseData).lockState3 == 1 || (this.m_data as PropBaseData).practiceLock == 1))
         {
            this.showLockEff(true);
         }
         else
         {
            this.showLockEff(false);
         }
      }
      
      private function showLockEff(param1:Boolean) : void
      {
         if(param1)
         {
            if(!this.m_lockEff)
            {
               this.m_lockEff = new Bitmap();
               addChild(this.m_lockEff);
               setChildIndex(this.m_text,numChildren - 1);
            }
            if(PropBaseData(this.m_data).lockState2 == 1)
            {
               this.m_lockEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Training").bitmapData;
            }
            else if(PropBaseData(this.m_data).lockState2 == 11)
            {
               this.m_lockEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Defending").bitmapData;
            }
            else if(PropBaseData(this.m_data).lockState3 == 1)
            {
               this.m_lockEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Searching").bitmapData;
            }
            else if(PropBaseData(this.m_data).practiceLock == 1)
            {
               this.m_lockEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Lock").bitmapData;
            }
            else
            {
               this.m_lockEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Lock").bitmapData;
            }
            this.m_lockEff.visible = true;
         }
         else if(Boolean(this.m_lockEff))
         {
            this.m_lockEff.visible = false;
         }
      }
      
      protected function updateQuality() : void
      {
         if(this.m_data is WeaponGhostData)
         {
            if(Boolean(this.m_qualityEff))
            {
               this.m_qualityEff.visible = false;
            }
            if(Boolean(this.m_mcQualityEff))
            {
               this.m_mcQualityEff.stop();
               this.m_mcQualityEff.visible = false;
            }
            return;
         }
         if(!this.m_showQualityEff)
         {
            if(Boolean(this.m_qualityEff))
            {
               this.m_qualityEff.visible = false;
            }
            if(Boolean(this.m_mcQualityEff))
            {
               this.m_mcQualityEff.stop();
               this.m_mcQualityEff.visible = false;
            }
            return;
         }
         if(Boolean(this.m_qualityEff))
         {
            this.m_qualityEff.visible = false;
         }
         if(Boolean(this.m_mcQualityEff))
         {
            this.m_mcQualityEff.stop();
            this.m_mcQualityEff.visible = false;
         }
         if(this.m_data.quality < 3)
         {
            return;
         }
         if(this.m_data.quality == 6 || this.m_data is PropBaseData && ((this.m_data as PropBaseData).ItemKind1 == DefineIk.IK1_MENTAL_METHOD && (this.m_data as PropBaseData).ItemKind2 == DefineIk.IK2_MENTAL_METHOD && this.m_data.quality == 5))
         {
            if(!this.m_mcQualityEff)
            {
               this.m_mcQualityEff = Global.g_ResourcesManager.getResForDisObj("SJ_Common_Item_God") as MovieClip;
               this.m_mcQualityEff.x = 18.3;
               this.m_mcQualityEff.y = 18.2;
               addChild(this.m_mcQualityEff);
            }
            this.m_mcQualityEff.play();
            this.m_mcQualityEff.visible = true;
            return;
         }
         if(!this.m_qualityEff)
         {
            this.m_qualityEff = new Bitmap();
            addChild(this.m_qualityEff);
            setChildIndex(this.m_text,numChildren - 1);
         }
         if(this.m_data.quality == 3)
         {
            if(this.m_data is PropFitData && ((this.m_data as PropFitData).ItemKind1 != constCFG.IK1_EQUIP || (this.m_data as PropFitData).ItemKind2 == constCFG.IK2_SOUL))
            {
               this.m_qualityEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Blue").bitmapData;
               this.m_qualityEff.visible = true;
               this.m_qualityEff.x = -2;
               this.m_qualityEff.y = -2;
            }
         }
         else if(this.m_data.quality == 4)
         {
            if(this.m_data is SkillData)
            {
               this.m_qualityEff.bitmapData = UIFactory.getBitmap("SJ_Common_Skill_Purple").bitmapData;
               this.m_qualityEff.x = -6;
               this.m_qualityEff.y = -6;
            }
            else
            {
               this.m_qualityEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Purple").bitmapData;
               this.m_qualityEff.x = -2;
               this.m_qualityEff.y = -2;
            }
            this.m_qualityEff.visible = true;
         }
         else if(this.m_data.quality == 5)
         {
            this.m_qualityEff.bitmapData = UIFactory.getBitmap("SJ_Common_Item_Gold").bitmapData;
            this.m_qualityEff.visible = true;
            this.m_qualityEff.x = -2;
            this.m_qualityEff.y = -2;
         }
      }
      
      protected function onAnimationLoadOver(param1:CellWrapperEvent) : void
      {
         if(this.m_data.actId > 0)
         {
            this.updateAnimation(this.m_data.actId);
         }
      }
      
      protected function updateAnimation(param1:int) : void
      {
         if(Boolean(this.m_icon))
         {
            this.m_icon.bitmapData = null;
         }
         if(!this.m_AnimationIcon)
         {
            this.m_AnimationIcon = new CellGraphicsWrapper(Global.g_ResourcesManager,this.graphics,constCFG.PROXY_RESOURCE_ICON);
            this.m_AnimationIcon.addEventListener(CellWrapperEvent.BITMAPDATA_LOAD_COMPLETE,this.onAnimationLoadOver);
         }
         var _loc2_:ActionData = IconActDataControl.getInstance().getIconAct(param1);
         if(Boolean(_loc2_))
         {
            this.m_AnimationIcon.reset(_loc2_);
         }
         this.refresh(0);
      }
      
      protected function updateIcon(param1:String) : void
      {
         if(Boolean(this.m_AnimationIcon) && Boolean(graphics))
         {
            this.graphics.clear();
         }
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap(param1,constCFG.PROXY_RESOURCE_ICON,this);
         if(Boolean(this.m_icon))
         {
            this.m_icon.bitmapData = _loc2_;
         }
         else
         {
            this.m_icon = new Bitmap(_loc2_);
         }
         if(!this.m_icon.parent)
         {
            addChild(this.m_icon);
            setChildIndex(this.m_text,numChildren - 1);
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(this.m_data.actId == 0)
         {
            this.updateIcon(this.m_data.icon);
         }
         else
         {
            this.updateAnimation(this.m_data.actId);
         }
      }
      
      protected function setDefaultIconText() : void
      {
         this.m_text.htmlText = DataUtils.getIconText(this.m_data);
         this.m_text.x = 35 - this.m_text.width;
      }
      
      public function setForceIconText(param1:String, param2:int = 0) : void
      {
         this.m_text.htmlText = param1;
         this.m_text.x = 35 - this.m_text.width;
         if(param2 == 1)
         {
            this.m_text.width = 45;
            this.m_text.autoSize = TextFieldAutoSize.NONE;
            this.m_textFormat.align = TextFormatAlign.CENTER;
            this.m_text.defaultTextFormat = this.m_textFormat;
            this.m_text.x = 0;
            this.m_text.y = 36;
         }
      }
      
      public function setIconMove(param1:Boolean) : void
      {
         this.m_data.move = param1;
      }
      
      public function set textVisible(param1:Boolean) : void
      {
         this.m_text.visible = param1;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.m_enabled = param1;
      }
      
      public function get enabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function get tipWidth() : int
      {
         return 210;
      }
      
      public function get textXY() : Point
      {
         return null;
      }
      
      public function set forceTip(param1:String) : void
      {
         this.m_forceTip = param1;
      }
      
      public function get tipContent() : String
      {
         if(this.m_forceTip != "")
         {
            return this.m_forceTip;
         }
         return DataUtils.getIconTipContent(this.m_data);
      }
      
      public function get tipImgs() : Array
      {
         var _loc3_:int = 0;
         var _loc4_:Bitmap = null;
         var _loc5_:SoulSlotXmlData = null;
         if(this.m_data is MedalItemData || this.m_data.actId > 0 || this.m_data is weaponSoulTipsData)
         {
            return null;
         }
         var _loc1_:Array = [];
         var _loc2_:Bitmap = new Bitmap(this.m_icon.bitmapData);
         _loc1_ = DataUtils.getIconTipImgs(this.m_data);
         _loc1_.push(_loc2_);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc3_];
            _loc4_.x = this.tipWidth - 10 - 36 * (_loc1_.length - _loc3_);
            _loc4_.y = 10;
            if(_loc3_ == 1)
            {
               _loc5_ = GameData.g_soulKeyBox.getValue(this.m_data.id);
               if(_loc5_.isGhost > 0)
               {
                  _loc4_.y = 5;
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get target() : DisplayObject
      {
         return this;
      }
      
      public function get direction() : int
      {
         return 0;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         this.graphics.clear();
         if(Boolean(this.m_data) && this.m_data.actId > 0)
         {
            this.m_AnimationIcon.render(param1);
         }
      }
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

