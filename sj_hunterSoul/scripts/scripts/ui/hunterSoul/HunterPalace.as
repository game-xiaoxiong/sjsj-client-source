package ui.hunterSoul
{
   import cfg.CatchItemCfg;
   import cfg.Global;
   import cfg.staticCFG;
   import control.data.DataSoulAvatarControl;
   import control.data.DataSoulPalace;
   import control.load.ResetBitmap;
   import control.prompt.PromptWindowControl;
   import data.CatchSoulData;
   import data.GameData;
   import data.SoulAvatarData;
   import data.gp.GPData;
   import data.hunterSoul.HunterData;
   import data.hunterSoul.HunterDataModel;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import data.topsspeed.TopsSpeedData;
   import define.GameText;
   import event.GameEvent;
   import event.LocalEvent;
   import event.MainUseEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import func.nation.UnitedNationsCFG;
   import module.ModuleManager;
   import module.StaticModule;
   import net.hunterSoul.HunterSend;
   import ui.PopUpControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.setting.value.GameSetMemoryData;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.movieClip.F_soulFrame;
   import uiComponent.text.F_label;
   import uiComponent.text.F_playerName;
   import uiComponent.window.F_window;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.HashMap;
   import utils.SWFUtils;
   import wx.events.ItemClickEvent;
   
   public class HunterPalace extends F_window
   {
      
      private static var m_showSlot:HunterSlot;
      
      private static const Result:Array = ["","icon_rank_f","icon_rank_f","icon_rank_c","icon_rank_b","icon_rank_a","icon_rank_s","icon_rank_ss"];
      
      private static const ResourceList:Array = ["HunterSoul_RES","HunterSoul_Forbidden","HunterSoul_Speed"];
      
      private static const LinkList:Array = ["SJ_HunterSoul_MainView","SJ_HunterSoul_Forbidden","SJ_HunterSoul_Speed"];
      
      private static const PageInfo:Array = [{
         "stage":4,
         "rows":[0,4,2,1,2],
         "columns":[0,6,3,3,3],
         "size":[0,1,2,3,2]
      },{
         "stage":2,
         "rows":[0,2,2,2],
         "columns":[0,3,3,3],
         "size":[0,2,2,2]
      },{
         "stage":1,
         "rows":[0,2,2,2],
         "columns":[0,3,3,3],
         "size":[0,2,2,2]
      }];
      
      private static const ButtonPoint:Point = new Point(3,3);
      
      private static var m_show:int = 3;
      
      private var m_palaceType:int;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_maxStage:int;
      
      private var m_maxRows:Array;
      
      private var m_maxColumns:Array;
      
      private var m_iconSize:Array;
      
      private var m_stageBar:F_tabBar;
      
      private var m_soulPageArr:Array;
      
      private var m_gridsArr:Array;
      
      private var m_soulCurPage:int;
      
      private var m_currSlot:HunterSlot;
      
      private var m_currPoint:Point;
      
      private var m_mySoulName:F_label;
      
      private var m_mySoulLevel:F_label;
      
      private var m_myName:F_playerName;
      
      private var m_mySoul:F_soulFrame;
      
      private var m_GpIconHolder:MovieClip;
      
      private var m_GpIcon:ResetBitmap;
      
      private var m_enter:F_button;
      
      private var m_btnTrain:F_button;
      
      private var m_catchSoul:F_button;
      
      private var m_txtTrain:TextField;
      
      private var m_degreeBar:MovieClip;
      
      private var m_resHolder:MovieClip;
      
      private var m_otherSoulName:F_label;
      
      private var m_otherSoulLevel:F_label;
      
      private var m_otherSoul:F_soulFrame;
      
      private var m_hunterRes:ResetBitmap;
      
      private var m_nationIcon:ResetBitmap;
      
      private var m_openCondition:F_label;
      
      private var m_mcCondition:MovieClip;
      
      private var m_mcSpecialTip:MovieClip;
      
      private var m_bottle:MovieClip;
      
      private var m_data:Array;
      
      private var _soulData:SoulSlotData;
      
      public function HunterPalace(param1:int)
      {
         this.m_palaceType = param1;
         var _loc2_:Object = PageInfo[param1];
         this.m_maxStage = _loc2_.stage;
         this.m_maxRows = _loc2_.rows;
         this.m_maxColumns = _loc2_.columns;
         this.m_iconSize = _loc2_.size;
         super();
      }
      
      public static function getData() : HunterData
      {
         if(m_showSlot)
         {
            return m_showSlot.getData() as HunterData;
         }
         return null;
      }
      
      public function get palaceType() : int
      {
         return this.m_palaceType;
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.moveable = false;
         exclusiveType = EXCLUSIVE_FULLSCREEN;
         m_resourceList = [ResourceList[this.m_palaceType]];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj(LinkList[this.m_palaceType]) as MovieClip;
         this.initBackGround();
         this.initGrid();
         this.bindingUI();
         this.m_currPoint = new Point(1,1);
         super.createChildren();
         this.updateGrid();
         this.resetCurrSlot();
         this.showSelectEff();
         this.initListerner();
         this.updateMyAvatar();
         HunterDataModel.getInstance().lockCallback = this.updateGrid;
         switch(HunterDataModel.getInstance().from)
         {
            case ModuleManager.FROM_DONT_CARE:
               break;
            case ModuleManager.FROM_MISSION:
               this.enterBattle();
         }
         HunterDataModel.getInstance().from = 0;
         HunterSend.requstDrigBottleData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         this.resetCurrSlot();
         this.showSelectEff();
         this.initListerner();
         this.updateMyAvatar();
         switch(HunterDataModel.getInstance().from)
         {
            case ModuleManager.FROM_DONT_CARE:
               break;
            case ModuleManager.FROM_MISSION:
               this.enterBattle();
         }
         HunterDataModel.getInstance().from = 0;
      }
      
      private function initListerner() : void
      {
         Global.g_Stage.addEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.m_stageBar.addEventListener(ItemClickEvent.ITEM_CLICK,this.onSwitchTab);
         this.m_enter.addDisObjectEventListener(MouseEvent.CLICK,this.onClickEnterBtn);
         this.m_btnTrain.addDisObjectEventListener(MouseEvent.CLICK,this.onClickTrainBtn);
         this.m_catchSoul.addEventListener(MouseEvent.CLICK,this.onCatchSoulClick);
         this.m_bottle.addEventListener(MouseEvent.CLICK,this.onBottleClick);
         this.m_bottle.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_bottle.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         Global.g_LocalEvents.addEventListener(LocalEvent.DRIG_BOTTLE,this.onUpdateButton);
      }
      
      private function removeListerner() : void
      {
         Global.g_Stage.removeEventListener(KeyboardEvent.KEY_DOWN,this.onKeyDown);
         this.m_stageBar.removeEventListener(ItemClickEvent.ITEM_CLICK,this.onSwitchTab);
         this.m_enter.removeDisObjectEventListener(MouseEvent.CLICK,this.onClickEnterBtn);
         this.m_btnTrain.removeDisObjectEventListener(MouseEvent.CLICK,this.onClickTrainBtn);
         this.m_catchSoul.removeEventListener(MouseEvent.CLICK,this.onCatchSoulClick);
         this.m_bottle.removeEventListener(MouseEvent.CLICK,this.onBottleClick);
         this.m_bottle.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_bottle.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function onSwitchTab(param1:ItemClickEvent) : void
      {
         this.selectSlot(param1.index,1,1);
         this.showSelectEff();
      }
      
      private function onClickEnterBtn(param1:MouseEvent) : void
      {
         this.onEnterHandler();
      }
      
      private function onClickTrainBtn(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_SOUL_TRAIN));
      }
      
      private function onEnterHandler() : void
      {
         if(Boolean(this._soulData.ball.stagePayOver) || Boolean(this._soulData.ball.veteranOver))
         {
            Global.g_promptControl.namespace1::autoDestroyTextAtMousePosition("当前出战武魂已过期");
            return;
         }
         var _loc1_:Boolean = false;
         if(this.m_palaceType == HunterDataModel.HUNTER_SOUL_SPEED)
         {
            this.openSpeedRoom();
            _loc1_ = true;
         }
         else
         {
            _loc1_ = this.enterBattle();
         }
         if(_loc1_)
         {
            this.windowClose();
         }
      }
      
      private function checkTimeEnable() : Boolean
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Array = null;
         var _loc6_:Number = NaN;
         var _loc7_:int = 0;
         switch(this.m_currSlot.getData().itemId)
         {
            case 10401:
               _loc1_ = Number(DateManage.getInstance().getTodayTimeStamp(12,30,0));
               _loc2_ = Number(DateManage.getInstance().getTodayTimeStamp(13,30,0));
               _loc3_ = Number(DateManage.getInstance().getTodayTimeStamp(20,0,0));
               _loc4_ = Number(DateManage.getInstance().getTodayTimeStamp(21,0,0));
               _loc5_ = [{
                  "start":_loc1_,
                  "end":_loc2_
               },{
                  "start":_loc3_,
                  "end":_loc4_
               }];
               _loc6_ = Number(DateManage.getInstance().getTime().time);
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  if(_loc6_ >= _loc5_[_loc7_]["start"] && _loc6_ <= _loc5_[_loc7_]["end"])
                  {
                     return true;
                  }
                  _loc7_++;
               }
               return false;
            default:
               return true;
         }
      }
      
      private function openSpeedRoom() : void
      {
         if(!this.m_currSlot || Boolean(this.m_currSlot.m_isEmpty) || !this.m_currSlot.enabled)
         {
            return;
         }
         var _loc1_:HunterData = HunterDataModel.getInstance().getSpeedDataBySoulId(this.m_currSlot.getData().itemId);
         if(_loc1_)
         {
            Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_SPEED,_loc1_.passID));
         }
      }
      
      private function enterBattle() : Boolean
      {
         var _loc2_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         if(staticCFG.count_Hunter <= 0)
         {
            StaticModule.hintTextControl.namespace2::showMsgById(GameText.TID_PASS_HUNTER);
            return false;
         }
         if(!this.m_currSlot || Boolean(this.m_currSlot.m_isEmpty) || !this.m_currSlot.enabled)
         {
            return false;
         }
         var _loc1_:HashMap = HunterDataModel.getInstance().lockSoulArr;
         if(Boolean(_loc1_.getValue(this.m_currSlot.getData().itemId)) && _loc1_.getValue(this.m_currSlot.getData().itemId) == true)
         {
            switch(this.m_currSlot.getData().itemId)
            {
               case 10027:
               case 10096:
                  this.showMudHouseTip();
                  break;
               default:
                  _loc2_ = "此武魂被锁，请查看桃源驿报了解最新情况";
                  _loc3_ = new PromptMsgCanCallBack(_loc2_,"系统提示",PromptWindowControl.PROMPT_TYPE_OK);
                  _loc3_.yesLabel = "确认";
                  PromptWindowControl.getInstance().prompt(_loc3_);
            }
            return false;
         }
         if(this.checkTimeEnable() == false)
         {
            Global.g_promptControl.namespace1::autoDestroyTextAtMousePosition("未到开启时间");
            return false;
         }
         m_showSlot = this.m_currSlot;
         Global.g_LocalEvents.dispatchEvent(new GameEvent(GameEvent.NEW_GUIDE_HUNTER_SOUL_PRESS_START));
         if(this.m_soulCurPage == 3)
         {
            if(GameData.me.nowVit < 5)
            {
               StaticModule.hintTextControl.namespace2::showMsgByIdArg(GameText.TID_PASS_NOTENOUGH_VITALITY,[5]);
               return true;
            }
            Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_HUNTER_ROOM,this.m_currSlot.getData().itemId));
         }
         else
         {
            if(GameData.me.nowVit < 1)
            {
               StaticModule.hintTextControl.namespace2::showMsgByIdArg(GameText.TID_PASS_NOTENOUGH_VITALITY,[1]);
               return true;
            }
            sj_hunterSoul.getInstance().openLoadingPanel();
         }
         return true;
      }
      
      override public function windowClose() : void
      {
         this.m_enter.showUpState();
         sj_hunterSoul.getInstance().closePanel();
      }
      
      private function showMudHouseTip() : void
      {
         Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_MUDHORSE_EXCHANGE));
      }
      
      private function onCatchSoulClick(param1:MouseEvent) : void
      {
         if(!this.m_currSlot.getData())
         {
            return;
         }
         switch(this.m_palaceType)
         {
            case HunterDataModel.HUNTER_SOUL_NORMAL:
               this.windowClose();
               DataSoulPalace.getInstance().openCatchSoul(this.m_currSlot.getData().itemId);
               ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
               break;
            case HunterDataModel.HUNTER_SOUL_FORBIDDEN:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_FORBIDDEN_SKILLLIST,this.m_currSlot.getData().itemId));
         }
      }
      
      private function initBackGround() : void
      {
         this.m_enter = new F_button(m_mainView["fla_StartBtn"]);
         this.m_btnTrain = new F_button(m_mainView["fla_btnTrain"]);
         this.m_txtTrain = m_mainView["fla_txtTrain"];
         this.m_txtTrain.visible = true;
         this.m_mySoul = new F_soulFrame(m_mainView["fla_mcMyHolder"],true);
         this.m_otherSoul = new F_soulFrame(m_mainView["fla_mcOtherHolder"],false);
         m_closeBtn = new F_button(m_mainView["fla_btnClose"]);
         this.m_resHolder = m_mainView["fla_mcResultHolder"];
         this.m_catchSoul = new F_button(m_mainView["fla_btnCatchSoul"]);
         this.m_GpIconHolder = m_mainView["fla_mcGPIconHolder"];
         this.m_GpIcon = new ResetBitmap();
         this.m_nationIcon = new ResetBitmap();
         SWFUtils.replaceDisplayObject(m_mainView["fla_mcNationEmblemHolder"],this.m_nationIcon);
         this.m_hunterRes = new ResetBitmap();
         this.m_resHolder.addChild(this.m_hunterRes);
         this.m_GpIconHolder.addChild(this.m_GpIcon);
         drawBackground(0,1);
         Global.g_CatchItemModule.namespace3::pushObjectOnContainer(CatchItemCfg.CATCH_DRAGON_SOUL,CatchItemCfg.TYPE_DRAGON,m_mainView,780,159);
      }
      
      private function bindingUI() : void
      {
         this.m_mySoulName = new F_label(m_mainView["fla_mySoulName"]);
         this.m_mySoulLevel = new F_label(m_mainView["fla_myLevel"]);
         this.m_myName = new F_playerName(m_mainView["fla_PlayerName"]);
         this.m_myName.showFrame = true;
         this.m_otherSoulName = new F_label(m_mainView["fla_SoulName"]);
         this.m_otherSoulLevel = new F_label(m_mainView["fla_soulLevel"]);
         this.m_openCondition = new F_label(m_mainView["fla_mcCondition"]["fla_textOpenCondition"]);
         this.m_mcCondition = m_mainView["fla_mcCondition"];
         if(m_mainView.hasOwnProperty("fla_mcSpecial"))
         {
            this.m_mcSpecialTip = m_mainView["fla_mcSpecial"];
            this.m_mcSpecialTip.visible = false;
         }
         this.m_degreeBar = m_mainView["fla_DegreeBar"];
         this.m_bottle = m_mainView["fla_button1"];
         this.m_bottle.visible = false;
      }
      
      private function initGrid() : void
      {
         var _loc2_:HunterSlot = null;
         var _loc4_:SimpleButton = null;
         var _loc5_:MovieClip = null;
         var _loc6_:F_label = null;
         var _loc7_:MovieClip = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:MovieClip = null;
         m_show = CatchSoulData.getInstance().m_max_stage;
         this.m_stageBar = new F_tabBar();
         var _loc1_:int = 1;
         while(_loc1_ <= this.m_maxStage)
         {
            _loc4_ = m_mainView["fla_btnPage" + _loc1_] as SimpleButton;
            _loc4_.visible = _loc1_ <= m_show;
            this.m_stageBar.pushSimpleBtn(m_mainView["fla_btnPage" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         this.m_stageBar.setSelectIndexWithoutDispatchEvent(1);
         this.m_soulPageArr = [];
         _loc1_ = 1;
         while(_loc1_ <= this.m_maxStage)
         {
            _loc5_ = m_mainView["fla_mcHunterSoulPage" + _loc1_] as MovieClip;
            _loc5_.visible = false;
            this.m_soulPageArr[_loc1_] = _loc5_;
            if(_loc5_["fla_txtOpenTime"])
            {
               _loc6_ = new F_label(_loc5_["fla_txtOpenTime"]);
               if(_loc6_)
               {
                  _loc6_.text = "挑战时间：" + CatchSoulData.getInstance().m_timeDes;
                  _loc6_.bold = true;
                  _loc6_.visible = m_show == 4;
               }
            }
            _loc1_++;
         }
         this.m_gridsArr = [];
         var _loc3_:int = 1;
         while(_loc3_ <= this.m_maxStage)
         {
            this.m_gridsArr[_loc3_] = [];
            _loc7_ = this.m_soulPageArr[_loc3_];
            _loc8_ = 1;
            while(_loc8_ <= this.m_maxRows[_loc3_])
            {
               _loc9_ = 1;
               while(_loc9_ <= this.m_maxColumns[_loc3_])
               {
                  _loc10_ = "fla_mcSoulSlot" + (_loc8_ * 10 + _loc9_);
                  _loc11_ = _loc7_[_loc10_];
                  if(!_loc11_)
                  {
                     this.m_gridsArr[_loc3_].push(null);
                  }
                  else
                  {
                     if(this.m_palaceType != HunterDataModel.HUNTER_SOUL_NORMAL)
                     {
                        _loc2_ = new HunterSlot(_loc11_,2,1);
                        _loc2_.visible = false;
                     }
                     else if(_loc3_ > 1)
                     {
                        if(_loc3_ == 4)
                        {
                           _loc2_ = new HunterSlot(_loc11_,2,1);
                        }
                        else
                        {
                           _loc2_ = new HunterSlot(_loc11_,_loc3_);
                        }
                        _loc2_.visible = false;
                     }
                     else if(_loc9_ == 3 && _loc8_ == 3)
                     {
                        _loc2_ = new HunterSlot(_loc11_,2);
                     }
                     else
                     {
                        _loc2_ = new HunterSlot(_loc11_);
                     }
                     _loc2_.addEventListener(MouseEvent.CLICK,this.onSelectHandler);
                     _loc2_.setIndex(_loc9_,_loc8_);
                     this.m_gridsArr[_loc3_].push(_loc2_);
                  }
                  _loc9_++;
               }
               _loc8_++;
            }
            _loc3_++;
         }
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         sj_hunterSoul.getInstance().requestBottle(this.m_data);
      }
      
      private function onUpdateButton(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         if(_loc2_[0] == 3)
         {
            this.m_data = _loc2_;
            this.m_bottle.visible = _loc2_[2] == 0;
         }
      }
      
      private function onSelectHandler(param1:MouseEvent) : void
      {
         if(this.m_currSlot)
         {
            this.m_currSlot.selected = false;
         }
         this.m_currSlot = param1.target as HunterSlot;
         this.showSelectEff();
         this.m_currPoint.x = this.m_currSlot.getIndex().x;
         this.m_currPoint.y = this.m_currSlot.getIndex().y;
      }
      
      public function selSoulByServer(param1:int) : void
      {
         var _loc2_:HunterData = null;
         if(!m_loadCompleted)
         {
            return;
         }
         var _loc3_:Vector.<HunterData> = HunterDataModel.getInstance().getList(this.m_palaceType);
         for each(_loc2_ in _loc3_)
         {
            if(_loc2_.sceneID == param1)
            {
               break;
            }
         }
         if(_loc2_.itemId == 10010)
         {
            return;
         }
         this.updateOtherAvatar(_loc2_);
      }
      
      public function updateGrid() : void
      {
         var _loc2_:HunterData = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:HunterSlot = null;
         if(!m_loadCompleted)
         {
            return;
         }
         var _loc1_:Vector.<HunterData> = HunterDataModel.getInstance().getList(this.m_palaceType);
         for each(_loc2_ in _loc1_)
         {
            _loc3_ = int(_loc2_.pageID);
            _loc4_ = _loc2_.slotID / 10;
            _loc5_ = _loc2_.slotID % 10;
            _loc6_ = (_loc4_ - 1) * this.m_maxColumns[_loc3_] + (_loc5_ - 1);
            if(this.m_gridsArr[_loc3_])
            {
               _loc7_ = this.m_gridsArr[_loc3_][_loc6_];
               if(_loc7_)
               {
                  _loc7_.visible = true;
                  _loc7_.update(_loc2_);
                  _loc7_.updateTime(TopsSpeedData.instance.getTimeByPassId(_loc2_.passID));
                  _loc7_.enabled = _loc2_.enable;
               }
            }
         }
         if(Boolean(this.m_currSlot) && Boolean(this.m_currSlot.enabled))
         {
            this.m_enter.enabled = true;
         }
         else
         {
            this.m_enter.enabled = false;
         }
      }
      
      private function updateMyAvatar() : void
      {
         this._soulData = SoulModel.getInstance().getSoul(GameData.me.slotID);
         var _loc1_:int = int(this._soulData.itemId);
         var _loc2_:int = int(this._soulData.ball.avatarResId);
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(_loc2_);
         var _loc4_:SoulSlotXmlData = SoulModel.getInstance().getAttrKeyBox().getValue(_loc1_);
         if(this._soulData.ball.soulSkinItem > 0)
         {
            _loc2_ = _loc1_;
         }
         if(_loc3_)
         {
            this.m_mySoul.resetSoul(_loc2_,this._soulData.ball.soulSkinItem);
            this.m_mySoulName.text = _loc3_.name;
         }
         else
         {
            this.m_mySoul.resetSoul(_loc1_,this._soulData.ball.soulSkinItem);
            this.m_mySoulName.text = _loc4_.name;
         }
         this.m_mySoulLevel.text = this._soulData.ball.soulBallLv.toString();
         this.m_myName.update(GameData.me);
         this.m_GpIcon.getBitmapDataByStr(GPData.getInstance().getGPIcon(GameData.me.vipLevel));
         if(!GameData.me.IAmGP)
         {
            this.m_GpIcon.filters = ColorTool.FILTER_GREY_COLOR;
         }
         else
         {
            this.m_GpIcon.filters = null;
         }
      }
      
      public function updateOtherAvatar(param1:HunterData = null) : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         if(!param1)
         {
            if(!this.m_currSlot || Boolean(this.m_currSlot.m_isEmpty))
            {
               return;
            }
            if(!this.m_currSlot.getData())
            {
               return;
            }
            param1 = this.m_currSlot.getData() as HunterData;
         }
         if(!param1)
         {
            return;
         }
         var _loc2_:SoulSlotXmlData = GameData.g_soulKeyBox.getValue(param1.itemId);
         this.m_nationIcon.getBitmapDataByStr(UnitedNationsCFG.SMALL_ICON[_loc2_.country]);
         if(!_loc2_)
         {
            return;
         }
         this.m_otherSoul.resetSoul(param1.itemId);
         this.m_otherSoulName.text = _loc2_.name;
         this.m_otherSoulLevel.text = param1.level.toString();
         this.m_degreeBar.gotoAndStop(param1.degree);
         this.m_openCondition.htmlText = param1.getOpenCondition();
         this.m_mcCondition.visible = !param1.enable;
         if(this.m_mcSpecialTip != null)
         {
            this.m_mcSpecialTip.visible = false;
            if(param1.itemId == 10096)
            {
               if(HunterDataModel.getInstance().checkSoulIsLock(10096))
               {
                  this.m_mcSpecialTip.visible = true;
               }
            }
         }
         this.m_hunterRes.getBitmapDataByStr(Result[param1.passRes]);
      }
      
      private function selectSlot(param1:int, param2:int, param3:int) : Boolean
      {
         var _loc5_:int = 0;
         if(this.m_soulCurPage != param1)
         {
            if(this.m_soulPageArr[this.m_soulCurPage])
            {
               this.m_soulPageArr[this.m_soulCurPage].visible = false;
            }
            this.m_soulCurPage = param1;
            this.m_soulPageArr[this.m_soulCurPage].visible = true;
            if(this.m_stageBar.selectIndex != this.m_soulCurPage)
            {
               this.m_stageBar.setSelectIndexWithoutDispatchEvent(this.m_soulCurPage);
            }
         }
         if(this.isRandomBtn(new Point(param3,param2)))
         {
            _loc5_ = 14;
         }
         else
         {
            _loc5_ = (param2 - 1) * this.m_maxColumns[param1] + param3 - 1;
         }
         var _loc4_:HunterSlot = this.m_gridsArr[param1][_loc5_];
         if(!_loc4_)
         {
            return false;
         }
         if(this.m_currSlot)
         {
            this.m_currSlot.selected = false;
         }
         this.m_currSlot = _loc4_;
         this.m_currPoint.x = param3;
         this.m_currPoint.y = param2;
         return true;
      }
      
      private function resetCurrSlot() : void
      {
         if(HunterDataModel.getInstance().selectedSoulId == 0)
         {
            if(!this.m_currSlot)
            {
               this.selectSlot(1,1,1);
            }
            return;
         }
         var _loc1_:HunterData = HunterDataModel.getInstance().getSelectedData();
         if(_loc1_ != null)
         {
            this.selectSlot(_loc1_.pageID,_loc1_.slotID / 10,_loc1_.slotID % 10);
         }
         else
         {
            this.selectSlot(this.m_soulCurPage,1,1);
         }
         HunterDataModel.getInstance().selectedSoulId = 0;
      }
      
      private function showSelectEff(param1:Boolean = true) : void
      {
         if(!param1)
         {
            if(Boolean(this.m_currSlot) && this.m_currSlot.selected == true)
            {
               this.m_currSlot.selected = false;
            }
            return;
         }
         if(!this.m_currSlot)
         {
            return;
         }
         if(this.m_currSlot.selected == false)
         {
            this.m_currSlot.selected = true;
         }
         if(!this.m_currSlot.getData())
         {
            this.m_enter.enabled = false;
            this.m_catchSoul.enabled = false;
         }
         else
         {
            this.m_enter.enabled = this.m_currSlot.enabled;
            this.m_catchSoul.enabled = true;
         }
         this.updateOtherAvatar();
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
         if(Boolean(staticCFG.guideStopKey) || Boolean(staticCFG.otherStopKey) || Boolean(staticCFG.gradualOpenStopKey))
         {
            return;
         }
         if(visible == false || isPopUp == false || PopUpControl.checkIsTop(this) == false)
         {
            return;
         }
         var _loc2_:int = int(param1.keyCode);
         switch(_loc2_)
         {
            case GameSetMemoryData.s_down_keyCode:
               if(this.isRandomBtn())
               {
                  this.m_currPoint.y = ButtonPoint.y + 2;
               }
               else
               {
                  this.m_currPoint.y += 1;
               }
               break;
            case GameSetMemoryData.s_up_keyCode:
               if(this.isRandomBtn())
               {
                  --ButtonPoint.y;
               }
               else
               {
                  --this.m_currPoint.y;
               }
               break;
            case GameSetMemoryData.s_left_keyCode:
               if(this.isRandomBtn())
               {
                  --ButtonPoint.x;
               }
               else
               {
                  --this.m_currPoint.x;
               }
               break;
            case GameSetMemoryData.s_right_keyCode:
               if(this.isRandomBtn())
               {
                  this.m_currPoint.x = ButtonPoint.x + 2;
               }
               else
               {
                  this.m_currPoint.x += 1;
               }
               break;
            case GameSetMemoryData.s_quickyOpenTrainCode:
               Global.g_LocalEvents.dispatchEvent(new MainUseEvent(MainUseEvent.OPEN_TO_MAIN,MainUseEvent.OPEN_SOUL_TRAIN));
               break;
            case GameSetMemoryData.s_attack_keyCode:
               this.onEnterHandler();
               return;
            default:
               return;
         }
         if(this.m_currPoint.x < 1)
         {
            if(this.m_soulCurPage == 1)
            {
               this.m_currPoint.x = this.m_maxColumns[this.m_soulCurPage];
               --this.m_currPoint.y;
            }
            else
            {
               this.selectSlot(this.m_soulCurPage - 1,1,this.m_maxColumns[this.m_soulCurPage - 1]);
            }
         }
         else if(this.m_currPoint.x > this.m_maxColumns[this.m_soulCurPage])
         {
            if(this.m_soulCurPage == this.m_maxStage)
            {
               this.m_currPoint.x = 1;
               ++this.m_currPoint.y;
            }
            else
            {
               this.selectSlot(this.m_soulCurPage + 1,1,1);
            }
         }
         if(this.m_currPoint.y < 1)
         {
            this.m_currPoint.y = this.m_maxRows[this.m_soulCurPage];
         }
         if(this.m_currPoint.y > this.m_maxRows[this.m_soulCurPage])
         {
            this.m_currPoint.y = 1;
         }
         this.onSelectSlot();
      }
      
      private function isRandomBtn(param1:Point = null) : Boolean
      {
         if(this.m_soulCurPage != 1)
         {
            return false;
         }
         if(!param1)
         {
            param1 = this.m_currPoint;
         }
         if(param1.x >= ButtonPoint.x && param1.x < ButtonPoint.x + 2)
         {
            if(param1.y >= ButtonPoint.y && param1.y < ButtonPoint.y + 2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function onSelectSlot() : void
      {
         var _loc1_:int = 0;
         if(this.isRandomBtn())
         {
            _loc1_ = 14;
         }
         else
         {
            _loc1_ = this.m_currPoint.x - 1 + (this.m_currPoint.y - 1) * this.m_maxColumns[this.m_soulCurPage];
         }
         var _loc2_:HunterSlot = this.m_gridsArr[this.m_soulCurPage][_loc1_];
         if(!_loc2_ || !_loc2_.getData())
         {
            this.m_currPoint.x = this.m_currSlot.getIndex().x;
            this.m_currPoint.y = this.m_currSlot.getIndex().y;
            this.showSelectEff();
            return;
         }
         if(this.m_currSlot)
         {
            this.m_currSlot.selected = false;
         }
         this.m_currSlot = _loc2_;
         this.showSelectEff();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.showSelectEff(false);
         this.removeListerner();
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_bottle.filters = this.filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_bottle.filters = null;
      }
   }
}

namespace namespace1 = "ui.prompt:IPromptControl";
namespace namespace2 = "ui.prompt:IHintTextControl";
namespace namespace3 = "control:ICatchItem";
