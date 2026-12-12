package ui.mainUI
{
   import cfg.Global;
   import control.HintTextControl;
   import control.data.DataEquipmentControl;
   import control.mouse.IMIMovePanel;
   import control.mouse.IMIMoveable;
   import control.mouse.IMInteractive;
   import control.mouse.MouseControl;
   import control.mouse.icon.AbsIconMove;
   import control.mouse.icon.IconPackage;
   import data.GameData;
   import data.LogOnData;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import func.GeneralRanking.GeneralRankingControl;
   import func.VeteranReturn.VeteranReturnControl;
   import func.emojiSystem.EmojiSystemControl;
   import func.fashionRoom.FashionDataControl;
   import func.fashionRoom.FashionRoomControl;
   import func.passTitle.PassTitleControl;
   import net.protocol.goods.Send;
   import render.role.PlayerFashion;
   import ui.backpack.PanelBackpack;
   import ui.newGuide.NewGuideControl;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import utils.DataUtils;
   
   public class RoleView extends F_displayPlugin implements IMIMovePanel
   {
      
      private static const SNOW_GRID_LIMIT:Array = [[7,300196,300200],[20,300195,300199],[8,300197,300201],[23,300198,300202]];
      
      public static const FILTER_GREY_COLOR:Array = [new ColorMatrixFilter([0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0])];
      
      private var m_view:MovieClip;
      
      private var m_point:int;
      
      private var m_player:PlayerFashion;
      
      private var m_playerHolder:MovieClip;
      
      private var m_btnRoom:SimpleButton;
      
      private var m_btnEmoji:SimpleButton;
      
      private var m_btnTitle:SimpleButton;
      
      private var m_hasCheckSO:Boolean = false;
      
      private var m_btnGemeralRanking:SimpleButton;
      
      private var m_btnVeteranReturn:SimpleButton;
      
      private var m_mcReturnRed:MovieClip;
      
      public function RoleView(param1:MovieClip)
      {
         super(param1);
         m_view = param1;
         initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:* = null;
         var _loc1_:int = 0;
         var _loc2_:* = null;
         m_playerHolder = m_view["fla_mcPlayerHolder"];
         m_player = new PlayerFashion();
         m_player.setNationIconPosition(-58,-24);
         m_playerHolder.addChild(m_player);
         m_btnRoom = m_view["fla_btnRoom"] as SimpleButton;
         m_btnRoom.addEventListener("click",onOpenFashionRoom);
         m_btnTitle = m_view["fla_btnTitle"] as SimpleButton;
         m_btnTitle.addEventListener("click",onOpenTitle);
         m_btnEmoji = m_view["fla_btnEmoji"] as SimpleButton;
         m_btnEmoji.addEventListener("click",onOpenEmojiRoom);
         m_btnGemeralRanking = m_view["fla_BtnGemeralRanking"] as SimpleButton;
         m_btnGemeralRanking.addEventListener("click",onGeneralRanking);
         m_btnVeteranReturn = m_view["fla_btnVeteranReturn"] as SimpleButton;
         m_btnVeteranReturn.addEventListener("click",onVeteranReturn);
         m_btnVeteranReturn.visible = false;
         m_mcReturnRed = m_view["fla_mcReturnRed"];
         m_mcReturnRed.mouseChildren = false;
         m_mcReturnRed.mouseEnabled = false;
         m_mcReturnRed.visible = false;
         addEventListener("mouseDown",onPanelMouseDown);
         Global.g_LocalEvents.addEventListener("player_suit_equip_change",updateSuitIcon);
         Global.g_LocalEvents.addEventListener("FASHION_CHANGED",onFashionChange);
         Global.g_LocalEvents.addEventListener("NEW_GUIDE_OVER",onNewGuideOver);
         Global.g_LocalEvents.addEventListener("FLASH_SO_POPUP",onPopupFlashSOWnd);
         Global.g_LocalEvents.addEventListener("FLASH_SO_CLOSE",onCloseFlashSOWnd);
         Global.g_LocalEvents.addEventListener("player_veteran_return_change",showReturnIcon);
         addEventListener("mouseDown",onPanelMouseDown);
         showReturnIcon(null);
      }
      
      private function onVeteranReturn(param1:MouseEvent) : void
      {
         VeteranReturnControl.getInstance().checkOpenPanel();
      }
      
      private function onGeneralRanking(param1:MouseEvent) : void
      {
         GeneralRankingControl.getInstance().openPanel();
      }
      
      private function onOpenFashionRoom(param1:MouseEvent) : void
      {
         FashionRoomControl.getInstance().openPanel();
      }
      
      private function onOpenTitle(param1:MouseEvent) : void
      {
         PassTitleControl.getInstance().openPanel();
      }
      
      private function onOpenEmojiRoom(param1:MouseEvent) : void
      {
         EmojiSystemControl.getInstance().openPanel();
      }
      
      private function onTakeOffFit(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         var _loc2_:F_absGrid = param1.target as F_absGrid;
         if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
         {
            HintTextControl.getInstance().showMsgById(805);
         }
         else
         {
            Send.takeoffFit(_loc2_.gridID,0);
         }
      }
      
      public function showReturnIcon(param1:LocalEvent = null) : void
      {
         if(VeteranReturnControl.getInstance().isReturn == 1 && VeteranReturnControl.getInstance().day < 31)
         {
         }
      }
      
      private function updateSuitIcon(param1:LocalEvent = null) : void
      {
         var _loc5_:PropBaseData = null;
         var _loc6_:Boolean = false;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         if(MainUIContorl.getInstance().mainUIView)
         {
            _loc3_ = 1;
            while(_loc3_ <= 2)
            {
               _loc6_ = true;
               for each(_loc2_ in SNOW_GRID_LIMIT)
               {
                  _loc5_ = DataEquipmentControl.getInstance().getProp(_loc2_[0]);
                  if(!(_loc5_ && _loc5_.itemId == _loc2_[_loc3_]))
                  {
                     _loc6_ = false;
                     break;
                  }
               }
               if(_loc6_)
               {
                  break;
               }
               _loc3_++;
            }
            if(_loc6_)
            {
               MainUIContorl.getInstance().mainUIView.changeGMButton(1);
            }
            else
            {
               MainUIContorl.getInstance().mainUIView.changeGMButton(0);
            }
         }
      }
      
      private function onFashionChange(param1:LocalEvent) : void
      {
         if(!NewGuideControl.getInstance().isInGuide())
         {
            m_player.setCurFashionStr(GameData.me.getFashionStr(LogOnData.userName));
         }
      }
      
      private function onPopupFlashSOWnd(param1:LocalEvent) : void
      {
         MainUIContorl.getInstance().openSOTipPanel();
      }
      
      private function onCloseFlashSOWnd(param1:LocalEvent) : void
      {
         MainUIContorl.getInstance().closeSOTipPanel();
      }
      
      private function onNewGuideOver(param1:LocalEvent) : void
      {
         onFashionChange(null);
      }
      
      public function openInit() : void
      {
         m_player.reset(GameData.me);
         if(m_hasCheckSO == false)
         {
            m_hasCheckSO = true;
            onFashionChange(null);
         }
         updateSuitIcon();
      }
      
      private function onPanelMouseDown(param1:MouseEvent) : void
      {
         MouseControl.getInstance().onMouseUp(param1.target as IMInteractive);
      }
      
      public function accept(param1:IMIMoveable) : void
      {
         var _loc4_:IconPackage = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc6_:int = int(_loc2_.toIndex);
         var _loc5_:int = int(_loc2_.orgIndex);
         var _loc3_:PropBaseData = _loc2_.absIconData as PropBaseData;
         if(_loc2_)
         {
            _loc2_.moveable = true;
         }
         if(param1.parentMoveAccept is PanelBackpack)
         {
            _loc4_ = _loc2_ as IconPackage;
            if(!_loc4_)
            {
               return;
            }
            if(DataUtils.isSuitProp(_loc3_))
            {
               _loc4_.doubleClickUse();
               return;
            }
         }
      }
      
      public function onPickUp(param1:IMIMoveable) : void
      {
      }
      
      public function onThrowAway(param1:IMIMoveable) : void
      {
         var _loc4_:* = null;
         var _loc2_:AbsIconMove = param1 as AbsIconMove;
         var _loc6_:int = int(_loc2_.toIndex);
         var _loc5_:int = int(_loc2_.orgIndex);
         var _loc3_:PropBaseData = _loc2_.absIconData as PropBaseData;
         if(FashionDataControl.getInstance().getEmptyStationCount() < 1)
         {
            HintTextControl.getInstance().showMsgById(805);
         }
         else
         {
            Send.takeoffFit(_loc3_.ItemKind2,0);
         }
      }
      
      public function onDoubleAccept(param1:IMIMoveable) : void
      {
      }
      
      public function onPickUpFinish(param1:IMIMoveable) : void
      {
      }
      
      public function set enabled(param1:Boolean) : void
      {
      }
      
      public function get enabled() : Boolean
      {
         return true;
      }
   }
}

