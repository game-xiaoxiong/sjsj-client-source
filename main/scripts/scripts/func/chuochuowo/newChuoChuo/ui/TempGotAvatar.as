package func.chuochuowo.newChuoChuo.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import uiComponent.grid.F_absGrid;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class TempGotAvatar
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_avatarNum:int = -1;
      
      private var m_prop:PropBaseData;
      
      private var m_itemtip:F_itemTip;
      
      private var couponList:Array;
      
      public function TempGotAvatar(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_itemtip = new F_itemTip(m_content);
         m_grid = new F_absGrid(param2,m_content["fla_topHolder"]);
         m_grid.tipEnabled = false;
         m_index = param2;
         m_prop = GameData.g_propList.getProp(getPropId(m_index));
      }
      
      private function getPropId(param1:int) : int
      {
         return ChuoChuoWoModule.getInstance().getIconId(param1);
      }
      
      public function update() : void
      {
         var _loc1_:int = 0;
         _loc1_ = ChuoChuoWoModule.getInstance().getTempAvatarNum(m_index);
         m_itemtip.tipContent = m_prop.name;
         setAvatarNum(_loc1_);
         if(_loc1_ != 0)
         {
            m_content.buttonMode = true;
            m_content.addEventListener("click",onMouseClick);
         }
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         if(m_avatarNum > 0 && ChuoChuoWoModule.getInstance().getHolderNum(m_index) < m_avatarNum)
         {
            ChuoChuoWoModule.getInstance().setExchangeAvatar(m_index);
         }
      }
      
      private function setAvatarNum(param1:int) : void
      {
         if(m_avatarNum == param1)
         {
            return;
         }
         m_avatarNum = param1;
         m_prop.curHeapNum = param1;
         m_grid.addOrUpdateIcon(m_prop);
         m_grid.getGridIcon().showQualityEff = false;
         if(param1 == 0)
         {
            m_content.filters = ColorTool.FILTER_GREY_COLOR;
            m_content.buttonMode = false;
            m_content.removeEventListener("click",onMouseClick);
         }
         else
         {
            m_content.filters = [];
            m_content.buttonMode = true;
            m_content.addEventListener("click",onMouseClick);
         }
      }
   }
}

