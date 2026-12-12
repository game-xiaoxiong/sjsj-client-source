package func.chuochuowo.newChuoChuo.ui
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.chuochuowo.newChuoChuo.data.ChuoChuoWoData;
   import func.mallActivity.MallMainViewControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import ui.commonComponent.CommonSubUI;
   import uiComponent.grid.F_absGrid;
   import wx.core.UIComponent;
   
   public class ChuoChuoPage extends CommonSubUI
   {
      
      private var m_mcGun:MovieClip;
      
      private var m_avatarUIVec:Vector.<ChuoChuoAvatarUI>;
      
      private var m_txtPayed:TextField;
      
      private var m_gunziVec:Vector.<F_absGrid>;
      
      private var m_txtGunziVec:Vector.<TextField>;
      
      private var m_btnVec:Vector.<SimpleButton>;
      
      private var m_funcData:ChuoChuoWoData;
      
      private var m_goldTenBtn:SimpleButton;
      
      private var m_normalTenBtn:SimpleButton;
      
      private var m_glowFilter:GlowFilter = new GlowFilter(16711680);
      
      public function ChuoChuoPage(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_avatarUIVec = new Vector.<ChuoChuoAvatarUI>();
         m_mcGun = Global.g_ResourcesManager.getResForDisObj("Fla_ChuoChuoGun") as MovieClip;
         m_funcData = ChuoChuoWoModule.getInstance().funcData;
         m_gunziVec = new Vector.<F_absGrid>();
         m_btnVec = new Vector.<SimpleButton>();
         m_txtGunziVec = new Vector.<TextField>();
         var _loc2_:int = 1;
         _loc2_ = 1;
         while(_loc2_ <= 12)
         {
            m_avatarUIVec.push(new ChuoChuoAvatarUI(m_content["fla_TouXiang" + _loc2_],_loc2_,m_mcGun));
            _loc2_++;
         }
         _loc1_ = 1;
         while(_loc1_ <= 2)
         {
            m_txtGunziVec.push(m_content["fla_txtGunzi" + _loc1_]);
            m_gunziVec.push(new F_absGrid(0,m_content["fla_mcGridBang" + _loc1_]));
            m_gunziVec[_loc1_ - 1].buttonMode = true;
            m_gunziVec[_loc1_ - 1].addEventListener("click",onGridClick);
            m_btnVec.push(m_content["fla_btnGetBang" + _loc1_]);
            m_btnVec[_loc1_ - 1].addEventListener("click",onGotoGetBang);
            _loc1_++;
         }
         m_txtPayed = m_content["fla_YiKaiTong_text"] as TextField;
         m_gunziVec[0].addOrUpdateIconByPropId(30269);
         m_gunziVec[1].addOrUpdateIconByPropId(30270);
         m_goldTenBtn = m_content["Fla_goldTenBtn"] as SimpleButton;
         m_goldTenBtn.addEventListener("click",onGoldTenClick);
         m_normalTenBtn = m_content["fla_normaltenBtn"] as SimpleButton;
         m_normalTenBtn.addEventListener("click",onNormalTenClick);
         setGunzi(0);
      }
      
      public function setGunzi(param1:int) : void
      {
         m_gunziVec[param1].content.filters = [m_glowFilter];
         m_gunziVec[1 - param1].content.filters = [];
         m_mcGun.gotoAndStop(param1 * 2 + 1);
         updateGunze();
      }
      
      private function onGridClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_gunziVec.indexOf(F_absGrid(param1.currentTarget));
         ChuoChuoWoModule.getInstance().currentGunzi = _loc2_;
      }
      
      private function onNormalTenClick(param1:MouseEvent) : void
      {
         ChuoChuoWoModule.getInstance().currentGunzi = 1;
         onTenClick(null);
      }
      
      private function onGoldTenClick(param1:MouseEvent) : void
      {
         ChuoChuoWoModule.getInstance().currentGunzi = 0;
         onTenClick(null);
      }
      
      private function onTenClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         if(ChuoChuoWoModule.getInstance().alertPanel())
         {
            _loc2_ = ChuoChuoWoModule.getInstance().currentGunzi;
            _loc3_ = ChuoChuoWoModule.getInstance().getTenOnKeyCount();
            _loc4_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc4_.push(_loc5_ + 1);
               _loc5_++;
            }
            ChuoChuoWoModule.getInstance().m_tenClick = true;
            ChuoChuoWoModule.getInstance().requestScratchSoul(_loc4_);
         }
      }
      
      private function onGotoGetBang(param1:MouseEvent) : void
      {
         var _loc2_:int = m_btnVec.indexOf(SimpleButton(param1.currentTarget));
         ChuoChuoWoModule.getInstance().closePanel();
         switch(_loc2_)
         {
            case 0:
               MallMainViewControl.getInstance().openMallMainView();
               break;
            case 1:
               ZhenZhangLiaoControl.getInstance().openPanelByPage(3);
               ChuoChuoWoModule.getInstance().closePanel();
         }
      }
      
      public function receiveChuoChuo(param1:int, param2:int) : void
      {
         if(param1 > 0)
         {
            m_avatarUIVec[param1 - 1].receiveChuoChuo(param2);
         }
      }
      
      public function updateGunze() : void
      {
         if(ChuoChuoWoModule.getInstance().funcData.checkLeaveTime() == false)
         {
            m_mcGun.filters = [];
         }
         else
         {
            m_mcGun.filters = [];
         }
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(ChuoChuoWoModule.getInstance().funcData.totalLeaveTime <= 0)
         {
            m_mcGun.filters = [];
         }
         else
         {
            m_mcGun.filters = [];
         }
         m_txtPayed.text = ChuoChuoWoModule.getInstance().funcData.payed.toString();
         _loc1_ = 0;
         while(_loc1_ < m_funcData.leaveTime.length)
         {
            m_txtGunziVec[_loc1_].text = m_funcData.leaveTime[_loc1_];
            _loc1_++;
         }
      }
   }
}

