package render.role
{
   import cfg.Global;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   
   public class RoleHPBar extends Sprite
   {
      
      private var m_background:BitmapData;
      
      private var m_hpbar:BitmapData;
      
      private var m_percent:int;
      
      public function RoleHPBar()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         m_background = Global.g_ResourcesManager.getResForBitmap("interface1_bloodBg_Png");
         m_hpbar = Global.g_ResourcesManager.getResForBitmap("interface1_bloodBar_Png");
         this.percent = 100;
      }
      
      public function set percent(param1:int) : void
      {
         var _loc2_:Matrix = null;
         if(m_percent != param1)
         {
            m_percent = param1;
            graphics.clear();
            _loc2_ = new Matrix();
            graphics.beginBitmapFill(m_background,_loc2_,false);
            graphics.drawRect(0,0,m_background.width,m_background.height);
            graphics.endFill();
            _loc2_.translate(1,2);
            graphics.beginBitmapFill(m_hpbar,_loc2_,false);
            graphics.drawRect(1,2,m_hpbar.width * m_percent / 100,m_hpbar.height);
            graphics.endFill();
         }
      }
   }
}

