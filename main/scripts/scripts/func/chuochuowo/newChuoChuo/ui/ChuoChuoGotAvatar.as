package func.chuochuowo.newChuoChuo.ui
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import ui.commonComponent.CommonFilterPack;
   import uiComponent.grid.F_absGrid;
   import utils.easing.TweenUtil;
   
   public class ChuoChuoGotAvatar
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_avatarNum:int = 0;
      
      private var m_prop:PropBaseData;
      
      private var m_brightTransform:CommonFilterPack;
      
      public function ChuoChuoGotAvatar(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_brightTransform = new CommonFilterPack(m_content);
         m_grid = new F_absGrid(param2,m_content);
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
         _loc1_ = ChuoChuoWoModule.getInstance().getAvatarNum(m_index);
         setAvatarNum(_loc1_);
      }
      
      private function setAvatarNum(param1:int) : void
      {
         if(m_avatarNum == param1)
         {
            return;
         }
         m_avatarNum = param1;
         if(m_avatarNum == 0)
         {
            m_grid.removeIcon();
            return;
         }
         m_prop.curHeapNum = param1;
         m_grid.addOrUpdateIcon(m_prop);
         m_grid.getGridIcon().showQualityEff = false;
         TweenUtil.tweenTo(m_brightTransform,0.3,{
            "brightness":255,
            "onComplete":brightDown
         });
      }
      
      private function brightDown(param1:*) : void
      {
         TweenUtil.tweenTo(m_brightTransform,0.6,{"brightness":0});
      }
   }
}

