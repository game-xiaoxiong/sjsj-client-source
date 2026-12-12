package ui.godSelected.panel.synth
{
   import animation.ITween;
   import control.data.DataWeaponGhostControl;
   import control.mouse.IMIMoveAccept;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import data.GameData;
   import data.propData.WeaponGhostData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.godSelected.GodSelectedControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class WeaponGhostSynthFunc extends F_displayPlugin implements ITween, IMIMoveAccept
   {
      
      public static const ITEM_NUM:int = 2;
      
      public static const ENERGY_COST:Array = [0,100,300,500,800,1000];
      
      private var m_dstItem:F_absGrid;
      
      private var m_srcItems:Vector.<F_absGrid>;
      
      private var m_txtEnergy:F_label;
      
      private var m_btnConfirm:F_button;
      
      private var m_mcEnergy:MovieClip;
      
      private var m_mcLevelUpMovie:MovieClip;
      
      private var m_txtCost1:TextField;
      
      private var m_txtCost2:TextField;
      
      private var m_txtOldLv:TextField;
      
      private var m_txtNewLv:TextField;
      
      private var m_enabled:Boolean;
      
      public function WeaponGhostSynthFunc(param1:MovieClip)
      {
         super(param1);
         initUI();
      }
      
      public function get mcEnergy() : MovieClip
      {
         return m_mcEnergy;
      }
      
      private function initUI() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_absGrid = null;
         m_displayObject.addEventListener("mouseUp",onMouseUpPanel);
         m_displayObject.addEventListener("mouseDown",onMouseDownPanel);
         m_dstItem = new F_absGrid(0,m_displayObject["fla_mcDstItem"]);
         m_srcItems = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            _loc2_ = new F_absGrid(_loc1_,m_displayObject["fla_mcSrcItem" + _loc1_]);
            _loc2_.parentMoveAccept = this;
            _loc2_.addEventListener("mouseDown",onMouseUpHandler);
            m_srcItems.push(_loc2_);
            _loc1_++;
         }
         m_txtEnergy = new F_label(m_displayObject["fla_txtEnergy"] as TextField);
         m_btnConfirm = new F_button(m_displayObject["fla_btnConfirm"] as SimpleButton);
         m_btnConfirm.addEventListener("click",onConfirm);
         m_mcEnergy = m_displayObject["fla_mcExpIcon"] as MovieClip;
         m_mcLevelUpMovie = m_displayObject["fla_mcLevelUpMovie"] as MovieClip;
         m_mcLevelUpMovie.addFrameScript(m_mcLevelUpMovie.totalFrames - 1,OnMovieEnd);
         m_txtCost1 = m_displayObject["fla_txtCost1"];
         m_txtCost1.text = "0";
         m_txtCost2 = m_displayObject["fla_txtCost2"];
         m_txtCost2.text = "";
         m_txtOldLv = m_displayObject["fla_txtOldLv"];
         m_txtOldLv.text = "";
         m_txtNewLv = m_displayObject["fla_txtNewLv"];
         m_txtNewLv.text = "";
         onStopLevelUpMovie();
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         GodSelectedControl.getInstance().checkToSynth();
      }
      
      private function onMouseUpPanel(param1:MouseEvent) : void
      {
         param1.stopPropagation();
      }
      
      private function onMouseDownPanel(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:F_absGrid = null;
         param1.stopPropagation();
         var _loc3_:IMInteractive = MouseControl.getInstance().getCurrentDragThing();
         if(_loc3_)
         {
            if(_loc3_ is IMIMoveable && IMIMoveable(_loc3_).parentMoveAccept is WeaponGhostSynthFunc)
            {
               MouseControl.getInstance().onMouseUp(null);
            }
            else
            {
               _loc2_ = GodSelectedControl.getInstance().getEmptyIndex();
               if(_loc2_ > 0)
               {
                  _loc4_ = m_srcItems[_loc2_ - 1];
                  if(_loc4_)
                  {
                     MouseControl.getInstance().onMouseUp(_loc4_);
                  }
               }
            }
         }
      }
      
      private function onMouseUpHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(param1.target is IMInteractive)
         {
            MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
         }
      }
      
      public function refreshAll() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc11_:WeaponGhostData = null;
         var _loc8_:WeaponGhostData = null;
         var _loc9_:WeaponGhostData = null;
         var _loc6_:int = 0;
         var _loc10_:F_absGrid = null;
         var _loc2_:WeaponGhostData = null;
         var _loc7_:Boolean = true;
         var _loc3_:Array = GodSelectedControl.getInstance().synthData;
         m_dstItem.addOrUpdateIcon(_loc3_[0]);
         _loc6_ = 1;
         while(_loc6_ <= 2)
         {
            _loc10_ = m_srcItems[_loc6_ - 1];
            _loc2_ = _loc3_[_loc6_];
            if(_loc2_)
            {
               _loc2_ = DataWeaponGhostControl.getInstance().getProp(_loc2_.index);
            }
            if(_loc2_)
            {
               _loc2_.father = 1;
               _loc5_ += _loc2_.level;
               _loc1_ = int(_loc2_.quality);
            }
            else
            {
               _loc7_ = false;
            }
            _loc10_.addOrUpdateIcon(_loc2_,6,true);
            _loc6_++;
         }
         _loc8_ = _loc3_[1] ? DataWeaponGhostControl.getInstance().getProp(_loc3_[1].index) : null;
         _loc9_ = _loc3_[2] ? DataWeaponGhostControl.getInstance().getProp(_loc3_[2].index) : null;
         _loc11_ = _loc3_[0] ? DataWeaponGhostControl.getInstance().getProp(_loc3_[0].index) : null;
         _loc5_ = Math.min(10,_loc5_);
         _loc4_ = GodSelectedControl.getInstance().getLevelUpPowerByIdAndQuq(_loc5_,_loc1_);
         m_btnConfirm.enabled = _loc7_;
         if(_loc4_ > GameData.me.nowExp)
         {
            m_txtEnergy.htmlText = "<font color=\'#ff0000\'>" + _loc4_ + "/" + "</font>" + GameData.me.nowExp;
         }
         else
         {
            m_txtEnergy.htmlText = "<font color=\'#00ff00\'>" + _loc4_ + "/" + "</font>" + GameData.me.nowExp;
         }
         m_txtCost1.text = _loc4_;
         m_txtOldLv.text = _loc8_ ? _loc8_.name + "Lv." + _loc8_.level : "";
         m_txtCost2.text = _loc9_ ? _loc9_.name + "Lv." + _loc9_.level : "";
         m_txtNewLv.text = _loc11_ ? _loc11_.name + "Lv." + _loc11_.level : "";
         if(_loc11_ == null && _loc3_[0] && _loc3_[0].index == 0)
         {
            m_txtNewLv.text = _loc3_[0].name + "Lv." + _loc3_[0].level;
         }
      }
      
      public function refresh(param1:int) : void
      {
         m_dstItem.render(param1);
         for each(var _loc2_:F_absGrid in m_srcItems)
         {
            _loc2_.render(param1);
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         trace("accept");
         if(param1.parentMoveAccept is WeaponGhostSynthBag)
         {
            _loc3_ = int(param1.orgIndex);
            _loc2_ = int(param1.toIndex);
            GodSelectedControl.getInstance().selectItem(_loc3_,_loc2_);
         }
         else if(param1.parentMoveAccept is WeaponGhostSynthFunc)
         {
            _loc3_ = int(param1.orgIndex);
            _loc2_ = int(param1.toIndex);
            GodSelectedControl.getInstance().switchItem(_loc3_,_loc2_);
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
         trace("doubleAccept");
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
         trace("pickup");
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
         trace("pickupfinish");
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         trace("throwAway");
         var _loc2_:int = int(param1.orgIndex);
         GodSelectedControl.getInstance().unSelectItem(_loc2_);
      }
      
      public function get enabled() : Boolean
      {
         return m_enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_enabled = param1;
      }
      
      private function OnMovieEnd() : void
      {
         onStopLevelUpMovie();
      }
      
      private function clearDisData() : void
      {
         var _loc1_:Array = null;
         if(m_dstItem)
         {
            _loc1_ = GodSelectedControl.getInstance().synthData;
            if(_loc1_)
            {
               _loc1_[0] = null;
            }
            m_dstItem.addOrUpdateIcon(_loc1_[0]);
         }
         m_txtNewLv.text = "";
      }
      
      public function onPlayLevelUpMovie() : void
      {
         if(m_mcLevelUpMovie)
         {
            m_mcLevelUpMovie.visible = true;
            m_mcLevelUpMovie.gotoAndPlay(1);
         }
      }
      
      public function onStopLevelUpMovie() : void
      {
         if(m_mcLevelUpMovie)
         {
            m_mcLevelUpMovie.visible = false;
            m_mcLevelUpMovie.stop();
         }
         clearDisData();
      }
   }
}

