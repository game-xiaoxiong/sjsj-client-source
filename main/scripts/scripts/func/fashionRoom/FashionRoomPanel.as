package func.fashionRoom
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.constCFG;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.vip.VipEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.fashionRoom.extendFashionBag.ExtendFashionBagControl;
   import func.mallActivity.MallMainViewControl;
   import net.protocol.goods.Send;
   import newFunc.DrigBottle.DrigBottleControl;
   import render.cell.CellGraphicsWrapper;
   import uiComponent.checkBox.F_checkBoxGroup;
   import uiComponent.text.F_playerName;
   import uiComponent.text.F_textInput;
   import uiComponent.tip.F_itemTip;
   import uiComponent.window.F_window;
   
   public class FashionRoomPanel extends F_window
   {
      
      private var m_control:FashionDataControl = FashionDataControl.getInstance();
      
      private var m_bag:FashionBag;
      
      private var m_show:FashionShow;
      
      private var m_playerName:F_playerName;
      
      private var m_myFashion:F_itemTip;
      
      private var m_saveFashion:F_itemTip;
      
      private var m_buySuit:SimpleButton;
      
      private var m_gainGP:SimpleButton;
      
      private var m_previewBtn:SimpleButton;
      
      private var m_previewClose:SimpleButton;
      
      private var m_mcPreview:MovieClip;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_inputTxts:Vector.<F_textInput>;
      
      private var m_checkboxGroup:F_checkBoxGroup;
      
      public var moveCellIndex:int = -1;
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_bottle:MovieClip;
      
      private var _propId:int;
      
      private var _rewardId:int;
      
      private var _rewardNums:int;
      
      public function FashionRoomPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.hasMask = true;
         this.isExclusive = true;
         this.exclusiveType = 1;
         this.m_barType = 2;
         m_resourceList = ["FashionRoom"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         m_bag.popInit();
         invalidateDisplayList();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_mcPreview.visible = false;
         m_bag.removeInit();
      }
      
      private function onCheckBoxClick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(m_checkboxGroup.firstSelectedItem());
         if(_loc2_ == moveCellIndex)
         {
            moveCellIndex = -1;
            m_checkboxGroup.cleanSelected();
         }
         else
         {
            moveCellIndex = _loc2_;
         }
      }
      
      override protected function createChildren() : void
      {
         var _loc1_:int = 0;
         var _loc2_:F_textInput = null;
         _loc1_ = 0;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_FashionRoom_Panel") as MovieClip;
         m_bag = new FashionBag(m_mainView["fla_mcBag"] as MovieClip);
         m_show = new FashionShow(m_mainView["fla_mcFashion"] as MovieClip);
         m_playerName = new F_playerName(m_mainView["fla_txtName"] as TextField);
         m_playerName.showFrame = true;
         m_playerName.update(GameData.me);
         m_myFashion = new F_itemTip(m_mainView["fla_mcMyCollection"] as MovieClip);
         m_previewBtn = m_mainView["fla_mcReset"]["fla_btnPreview"] as SimpleButton;
         m_previewClose = m_mainView["fla_mcReset"]["fla_btnPreviewClost"] as SimpleButton;
         m_mcPreview = m_mainView["fla_mcReset"] as MovieClip;
         m_mcPreview.visible = false;
         m_inputTxts = new Vector.<F_textInput>();
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            if(m_mainView["fla_mcReset"]["fla_txtXY" + _loc1_])
            {
               _loc2_ = new F_textInput(m_mainView["fla_mcReset"]["fla_txtXY" + _loc1_]);
               m_inputTxts[_loc1_] = _loc2_;
               _loc2_.name = _loc1_.toString();
            }
            else
            {
               m_inputTxts[_loc1_] = null;
            }
            _loc1_++;
         }
         m_checkboxGroup = new F_checkBoxGroup();
         _loc1_ = 0;
         while(_loc1_ < 16)
         {
            m_checkboxGroup.pushCheckBoxMc(m_mainView["fla_mcReset"]["fla_checkBox" + _loc1_] as MovieClip);
            _loc1_++;
         }
         m_checkboxGroup.selectLimit = 1;
         m_checkboxGroup.cleanSelected();
         m_checkboxGroup.addEventListener("click",onCheckBoxClick);
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            m_myFashion.addEventListener("click",onClickSuitReset);
            m_myFashion.tipContent = "内网点击设置时装位置";
            m_previewBtn.addEventListener("click",onClickPreview);
            m_previewClose.addEventListener("click",onClickPreviewClose);
         }
         else
         {
            m_myFashion.tipContent = "敬请期待";
         }
         m_saveFashion = new F_itemTip(m_mainView["fla_mcSaveCollection"] as MovieClip);
         m_saveFashion.tipContent = "敬请期待";
         m_mc1 = m_mainView["fla_mc1"] as MovieClip;
         m_mc2 = m_mainView["fla_mcBag"]["fla_mc2"] as MovieClip;
         m_buySuit = m_mainView["fla_mcBag"]["fla_btnBuy"] as SimpleButton;
         m_gainGP = m_mainView["fla_btnGainGP"] as SimpleButton;
         m_buySuit.addEventListener("click",onClickBuySuit);
         m_gainGP.addEventListener("click",onClickGainGP);
         super.createChildren();
         Global.g_CatchItemModule.pushObjectOnContainer(4,1,m_mainView,394,83,-1,this);
         this.m_show.refresh();
         ExtendFashionBagControl.getInstance().pushMc(m_mainView["fla_mcBag"]["fla_mcExtendFashionBag"] as MovieClip);
         m_bottle = m_mainView["fla_button1"];
         m_bottle.visible = false;
         m_bottle.addEventListener("click",onBottleClick);
         m_bottle.addEventListener("mouseOver",onMouseOver);
         m_bottle.addEventListener("mouseOut",onMouseOut);
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         DrigBottleControl.getInstance().openPanel(6,1,_propId,_rewardId,_rewardNums);
      }
      
      public function updateBottle(param1:Array) : void
      {
         m_bottle.visible = param1[2] == 0;
         _propId = param1[3];
         _rewardId = param1[4];
         _rewardNums = param1[5];
      }
      
      override protected function titleBar_mouseDownHandler(param1:MouseEvent) : void
      {
      }
      
      private function onClickGainGP(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function onClickSuitReset(param1:MouseEvent) : void
      {
         var _loc3_:F_textInput = null;
         var _loc4_:CellGraphicsWrapper = null;
         var _loc5_:int = 0;
         this.m_mcPreview.visible = true;
         var _loc2_:Array = this.m_show.getFashionCells();
         _loc5_ = 0;
         while(_loc5_ < m_inputTxts.length)
         {
            _loc3_ = m_inputTxts[_loc5_];
            if(_loc3_)
            {
               _loc4_ = _loc2_[_loc5_];
               if(_loc4_.m_currentActionData)
               {
                  _loc3_.text = _loc4_.m_currentActionData.m_x + "," + _loc4_.m_currentActionData.m_y;
               }
            }
            _loc5_++;
         }
      }
      
      private function onClickPreview(param1:MouseEvent) : void
      {
         var _loc5_:CellGraphicsWrapper = null;
         var _loc4_:F_textInput = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = this.m_show.getFashionCells();
         _loc6_ = 0;
         while(_loc6_ < m_inputTxts.length)
         {
            _loc4_ = m_inputTxts[_loc6_];
            if(_loc4_ && _loc4_.text != "")
            {
               _loc5_ = _loc2_[_loc6_];
               if(_loc5_.m_currentActionData)
               {
                  _loc3_ = _loc4_.text.split(",");
                  if(_loc3_.length > 1)
                  {
                     _loc5_.m_currentActionData.m_x = Number(_loc3_[0]);
                     _loc5_.m_currentActionData.m_y = Number(_loc3_[1]);
                  }
               }
            }
            _loc6_++;
         }
      }
      
      public function moveFashionCell(param1:int) : void
      {
         var _loc3_:CellGraphicsWrapper = null;
         var _loc2_:Array = null;
         if(LoadingConf.g_insideVer || !LoadingConf.g_releaseVer)
         {
            if(this.moveCellIndex > 0)
            {
               _loc2_ = this.m_show.getFashionCells();
               _loc3_ = _loc2_[this.moveCellIndex - 1];
               if(_loc3_.m_currentActionData)
               {
                  switch(param1 - 37)
                  {
                     case 0:
                        _loc3_.m_currentActionData.m_x -= 1;
                        break;
                     case 1:
                        _loc3_.m_currentActionData.m_y -= 1;
                        break;
                     case 2:
                        _loc3_.m_currentActionData.m_x += 1;
                        break;
                     case 3:
                        _loc3_.m_currentActionData.m_y += 1;
                  }
                  onClickSuitReset(null);
               }
            }
         }
      }
      
      private function onClickPreviewClose(param1:MouseEvent) : void
      {
         this.m_mcPreview.visible = false;
      }
      
      private function onClickBuySuit(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView(true);
      }
      
      private function onSaveFashion(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:PropBaseData = null;
         _loc2_ = 0;
         while(_loc2_ < 8)
         {
            switch(m_control.getBackUpType(_loc2_) - 1)
            {
               case 0:
                  _loc3_ = m_control.getPropByItemId(m_control.getEquipedItem(_loc2_));
                  Send.useFit(_loc3_.index,_loc3_.ItemKind2,5);
                  break;
               case 1:
                  Send.takeoffFit(constCFG.Suit_Id_Map[_loc2_],0);
            }
            _loc2_++;
         }
         m_control.hasBackUp = false;
         m_control.backUpEquip();
      }
      
      public function refreshFashionShow() : void
      {
         if(this.m_show)
         {
            this.m_show.refresh();
         }
      }
      
      public function initAllIcons(param1:Boolean) : void
      {
         if(m_bag)
         {
            m_bag.initAllIcons(param1);
         }
      }
      
      public function takeOffFit(param1:String) : void
      {
         m_show.takeOffFit(param1);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         m_bottle.filters = filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         m_bottle.filters = null;
      }
   }
}

